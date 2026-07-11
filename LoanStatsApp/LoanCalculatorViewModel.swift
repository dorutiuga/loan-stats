import Amplify
import Foundation
internal import Combine
internal import AWSPluginsCore

@MainActor
final class LoanCalculatorViewModel: ObservableObject {
    enum InsuranceType: String, CaseIterable, Identifiable {
        case percent
        case fixed
        
        var id: String { rawValue }
        var label: String {
            switch self {
            case .percent: return "Percentage %"
            case .fixed: return "Fixed Amount"
            }
        }
    }
    
    @Published var principalText = "434000"
    @Published var interestText = "4.79"
    @Published var yearsText = "30"
    @Published var rateChangeAfterText = "3"
    @Published var newInterestText = "8.16"
    
    @Published var insuranceType: InsuranceType = .percent
    @Published var insuranceValueText = "0.026"
    
    @Published var loanName = ""
    @Published var dueDateText = "1"
    
    @Published var schedule: [ScheduleDetails] = []
    @Published var showSaveSheet = false
    @Published var isSaving = false
    @Published var saveErrorMessage: String?
    @Published var saveSuccessMessage: String?
    
    var principal: Double { Double(principalText) ?? 0 }
    var interest: Double { Double(interestText) ?? 0 }
    var years: Double { Double(yearsText) ?? 0 }
    var rateChangeAfter: Double? { Double(rateChangeAfterText) }
    var newInterest: Double? { Double(newInterestText) }
    var insuranceValue: Double { Double(insuranceValueText) ?? 0 }
    var dueDate: Int { Int(dueDateText) ?? 1 }
    
    var canGenerate: Bool {
        principal > 0 &&
        interest.isFinite &&
        years > 0 &&
        insuranceValue.isFinite
    }
    
    var canSaveLoan: Bool {
        !loanName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        (1...31).contains(dueDate)
    }
    
    func generateSchedule() {
        schedule = createSchedule()
        saveSuccessMessage = nil
        saveErrorMessage = nil
    }
    
    private func createSchedule() -> [ScheduleDetails] {
        let principalAmount = principal
        let annualRate = interest
        let totalMonths = max(1, Int(round(years * 12)))
        
        let monthsUntilRateChange: Int?
        if let value = rateChangeAfter, value > 0 {
            monthsUntilRateChange = Int(round(value * 12))
        } else {
            monthsUntilRateChange = nil
        }
        
        let initialMonthlyRate = annualRate / 100 / 12
        let newMonthlyRate = newInterest.map { $0 / 100 / 12 }
        
        func computeInsurance(for balance: Double) -> Double {
            switch insuranceType {
            case .percent:
                return balance * (insuranceValue / 100)
            case .fixed:
                return insuranceValue
            }
        }
        
        func computeMonthlyPayment(principal: Double, monthlyRate: Double, months: Int) -> Double {
            guard months > 0 else { return 0 }
            if monthlyRate == 0 { return principal / Double(months) }
            return (principal * monthlyRate) / (1 - pow(1 + monthlyRate, Double(-months)))
        }
        
        var balance = principalAmount
        var currentMonthlyPayment = computeMonthlyPayment(
            principal: principalAmount,
            monthlyRate: initialMonthlyRate,
            months: totalMonths
        )
        
        var rows: [ScheduleDetails] = []
        
        for month in 1...totalMonths {
            if
                let changeMonth = monthsUntilRateChange,
                let newRate = newMonthlyRate,
                month == changeMonth + 1
            {
                let remainingMonths = totalMonths - (month - 1)
                currentMonthlyPayment = computeMonthlyPayment(
                    principal: balance,
                    monthlyRate: newRate,
                    months: remainingMonths
                )
            }
            
            let rateToApply: Double
            if
                let changeMonth = monthsUntilRateChange,
                let newRate = newMonthlyRate,
                month > changeMonth
            {
                rateToApply = newRate
            } else {
                rateToApply = initialMonthlyRate
            }
            
            let interestPaid = balance * rateToApply
            let principalPaid = currentMonthlyPayment - interestPaid
            let insurancePaid = computeInsurance(for: balance)
            let totalPayment = currentMonthlyPayment + insurancePaid
            
            balance -= principalPaid
            if abs(balance) < 1e-8 { balance = 0 }
            
            let row = ScheduleDetails(
                month: month,
                payment: currentMonthlyPayment.rounded(toPlaces: 2),
                interestPaid: interestPaid.rounded(toPlaces: 2),
                principalPaid: principalPaid.rounded(toPlaces: 2),
                balance: balance.rounded(toPlaces: 2),
                totalPayment: totalPayment.rounded(toPlaces: 2),
                insurancePaid: insurancePaid.rounded(toPlaces: 2),
                duePaymentDate: "",
                paid: SchedulePaidInfo(
                    status: false,
                    paidMethod: .dueDate,
                    paidDate: "",
                    paidAmount: 0
                ),
                suggestedMonthlyExtra: 0
            )
            rows.append(row)
        }
        
        return rows
    }
    
    func saveLoan() async {
        saveErrorMessage = nil
        saveSuccessMessage = nil
        isSaving = true
        
        do {
            let savedId = try await saveLoanRecord()
            saveSuccessMessage = "Saved \(loanName) successfully."
            showSaveSheet = false
            print("Saved loan id: \(savedId ?? "unknown")")
        } catch {
            saveErrorMessage = error.localizedDescription
        }
        
        isSaving = false
    }
    
    private func saveLoanRecord() async throws -> String? {
        let loan = Loan(
            loanName: loanName,
            principal: principal,
            remainingPrincipal: principal,
            interest: interest,
            rateChangeAfter: Int(rateChangeAfter ?? 0),
            newInterest: newInterest ?? 0,
            insuranceType: insuranceType.rawValue,
            insuranceValue: insuranceValue,
            dueDate: dueDate,
            totalMonths: schedule.count,
            remainingMonths: schedule.count,
            schedule: schedule,
            currentMonthIndex: 0,
            isActive: false,
            startDate: isoDateString(),
            payments: [],
            endEarlyGoal: LoanEndEarlyGoal(
                years: 0,
                targetMonths: 0,
                suggestedMonthlyExtra: 0,
                updatedAt: isoDateString()
            ),
            loanStats: LoanStats(
                principalPaid: 0,
                interestPaid: 0,
                interestSaved: 0,
                insurancePaid: 0,
                insuranceSaved: 0
            )
        )
        
        let result = try await Amplify.API.mutate(request: .create(loan))
        switch result {
        case .success(let createdLoan):
            return createdLoan.id
        case .failure(let graphQLError):
            throw graphQLError
        }
    }
    
    private func isoDateString() -> String {
        ISO8601DateFormatter().string(from: Date())
    }
}
private extension Double {
    func rounded(toPlaces places: Int) -> Double {
        guard places >= 0 else { return self }
        let multiplier = pow(10.0, Double(places))
        return (self * multiplier).rounded() / multiplier
    }
}
