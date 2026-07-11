// swiftlint:disable all
import Amplify
import Foundation

public struct Loan: Model {
  public let id: String
  public var loanName: String
  public var principal: Double
  public var remainingPrincipal: Double
  public var interest: Double
  public var rateChangeAfter: Int
  public var newInterest: Double
  public var insuranceType: String
  public var insuranceValue: Double
  public var dueDate: Int
  public var totalMonths: Int
  public var remainingMonths: Int
  public var schedule: [ScheduleDetails?]
  public var currentMonthIndex: Int
  public var isActive: Bool
  public var startDate: String
  public var payments: [Payment?]
  public var endEarlyGoal: LoanEndEarlyGoal
  public var loanStats: LoanStats
  public var createdAt: Temporal.DateTime?
  public var updatedAt: Temporal.DateTime?
  
  public init(id: String = UUID().uuidString,
      loanName: String,
      principal: Double,
      remainingPrincipal: Double,
      interest: Double,
      rateChangeAfter: Int,
      newInterest: Double,
      insuranceType: String,
      insuranceValue: Double,
      dueDate: Int,
      totalMonths: Int,
      remainingMonths: Int,
      schedule: [ScheduleDetails?] = [],
      currentMonthIndex: Int,
      isActive: Bool,
      startDate: String,
      payments: [Payment?] = [],
      endEarlyGoal: LoanEndEarlyGoal,
      loanStats: LoanStats) {
    self.init(id: id,
      loanName: loanName,
      principal: principal,
      remainingPrincipal: remainingPrincipal,
      interest: interest,
      rateChangeAfter: rateChangeAfter,
      newInterest: newInterest,
      insuranceType: insuranceType,
      insuranceValue: insuranceValue,
      dueDate: dueDate,
      totalMonths: totalMonths,
      remainingMonths: remainingMonths,
      schedule: schedule,
      currentMonthIndex: currentMonthIndex,
      isActive: isActive,
      startDate: startDate,
      payments: payments,
      endEarlyGoal: endEarlyGoal,
      loanStats: loanStats,
      createdAt: nil,
      updatedAt: nil)
  }
  internal init(id: String = UUID().uuidString,
      loanName: String,
      principal: Double,
      remainingPrincipal: Double,
      interest: Double,
      rateChangeAfter: Int,
      newInterest: Double,
      insuranceType: String,
      insuranceValue: Double,
      dueDate: Int,
      totalMonths: Int,
      remainingMonths: Int,
      schedule: [ScheduleDetails?] = [],
      currentMonthIndex: Int,
      isActive: Bool,
      startDate: String,
      payments: [Payment?] = [],
      endEarlyGoal: LoanEndEarlyGoal,
      loanStats: LoanStats,
      createdAt: Temporal.DateTime? = nil,
      updatedAt: Temporal.DateTime? = nil) {
      self.id = id
      self.loanName = loanName
      self.principal = principal
      self.remainingPrincipal = remainingPrincipal
      self.interest = interest
      self.rateChangeAfter = rateChangeAfter
      self.newInterest = newInterest
      self.insuranceType = insuranceType
      self.insuranceValue = insuranceValue
      self.dueDate = dueDate
      self.totalMonths = totalMonths
      self.remainingMonths = remainingMonths
      self.schedule = schedule
      self.currentMonthIndex = currentMonthIndex
      self.isActive = isActive
      self.startDate = startDate
      self.payments = payments
      self.endEarlyGoal = endEarlyGoal
      self.loanStats = loanStats
      self.createdAt = createdAt
      self.updatedAt = updatedAt
  }
}