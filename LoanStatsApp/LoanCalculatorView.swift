import SwiftUI

struct LoanCalculatorView: View {
    @StateObject private var vm = LoanCalculatorViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    calculatorHeader
                    inputGrid
                    insuranceSection
                    generateButton
                    if !vm.schedule.isEmpty {
                        schedulePreview
                        saveButton
                    }
                }
                .padding()
            }
            .navigationTitle("Home Loan Calculator")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Refresh") {
                        vm.generateSchedule()
                    }
                }
            }
            .sheet(isPresented: $vm.showSaveSheet) { saveLoanSheet }
            .alert("Save Error", isPresented: Binding(
                get: { vm.saveErrorMessage != nil },
                set: { if !$0 { vm.saveErrorMessage = nil } }
            ), actions: {
                Button("OK", role: .cancel) {}
            }, message: {
                Text(vm.saveErrorMessage ?? "Unknown error")
            })
        }
    }

    private var calculatorHeader: some View {
        VStack(spacing: 8) {
            Text("🏠 Home Loan Calculator")
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
            Text("Generate a payment schedule, preview loan details, and save it to Amplify.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    private var inputGrid: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                loanField(title: "Loan Amount", text: $vm.principalText, placeholder: "115000")
                loanField(title: "Interest Rate (%)", text: $vm.interestText, placeholder: "7.99")
            }
            HStack(spacing: 16) {
                loanField(title: "Loan Period (years)", text: $vm.yearsText, placeholder: "30")
                loanField(title: "Rate Change After", text: $vm.rateChangeAfterText, placeholder: "2")
            }
            loanField(title: "New Interest Rate", text: $vm.newInterestText, placeholder: "6.5")
        }
    }

    private var insuranceSection: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Monthly Insurance")
                    .font(.headline)
                Spacer()
            }
            Picker("Insurance type", selection: $vm.insuranceType) {
                ForEach(LoanCalculatorViewModel.InsuranceType.allCases) { type in
                    Text(type.label).tag(type)
                }
            }
            .pickerStyle(.segmented)

            loanField(
                title: vm.insuranceType == .percent ? "Percent" : "Fixed Amount",
                text: $vm.insuranceValueText,
                placeholder: vm.insuranceType == .percent ? "0.026" : "55.40"
            )
        }
    }

    private var generateButton: some View {
        Button(action: vm.generateSchedule) {
            Text("Generate Loan Schedule")
                .frame(maxWidth: .infinity)
                .padding()
                .background(vm.canGenerate ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
        .disabled(!vm.canGenerate)
    }

    private var schedulePreview: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Schedule Preview")
                .font(.headline)
            ForEach(vm.schedule.prefix(6), id: \.month) { row in
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Month \(row.month)")
                            .bold()
                        Text("Payment: \(row.payment, format: .currency(code: Locale.current.currencyCode ?? "USD"))")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("Balance: \(row.balance, format: .currency(code: Locale.current.currencyCode ?? "USD"))")
                            .font(.subheadline)
                        Text("Interest: \(row.interestPaid, format: .currency(code: Locale.current.currencyCode ?? "USD"))")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(12)
            }
            if vm.schedule.count > 6 {
                Text("Showing first 6 of \(vm.schedule.count) payments")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
        }
    }

    private var saveButton: some View {
        Button(action: { vm.showSaveSheet = true }) {
            Text("Save Loan and Track Progress")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }

    private var saveLoanSheet: some View {
        NavigationView {
            Form {
                Section(header: Text("Loan Details")) {
                    TextField("Loan Name", text: $vm.loanName)
                    TextField("Payment Due Day", text: $vm.dueDateText)
                        .keyboardType(.numberPad)
                    Text("Loan Period: \(vm.yearsText) years")
                    Text("Initial Interest: \(vm.interestText)%")
                    if let newInterest = Double(vm.newInterestText) {
                        Text("New Interest after \(vm.rateChangeAfterText) years: \(newInterest)%")
                    }
                    Text("Insurance: \(vm.insuranceType == .percent ? "\(vm.insuranceValueText)%" : "\(vm.insuranceValueText)")")
                    Text("Total Months: \(vm.schedule.count)")
                }

                Section {
                    Button(action: {
                        Task { await vm.saveLoan() }
                    }) {
                        HStack {
                            Spacer()
                            if vm.isSaving {
                                ProgressView()
                            } else {
                                Text("Confirm & Save")
                                    .bold()
                            }
                            Spacer()
                        }
                    }
                    .disabled(!vm.canSaveLoan || vm.isSaving)
                }

                if let success = vm.saveSuccessMessage {
                    Section {
                        Text(success)
                            .foregroundColor(.green)
                    }
                }
            }
            .navigationTitle("Confirm Loan Save")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        vm.showSaveSheet = false
                    }
                }
            }
        }
    }

    private func loanField(title: String, text: Binding<String>, placeholder: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            TextField(placeholder, text: text)
                .keyboardType(.decimalPad)
                .padding()
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(12)
        }
    }

}

struct LoanCalculatorView_Previews: PreviewProvider {
    static var previews: some View {
        LoanCalculatorView()
    }
}
