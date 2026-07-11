// swiftlint:disable all
import Amplify
import Foundation

public struct ScheduleDetails: Embeddable {
  var month: Int
  var payment: Double
  var interestPaid: Double
  var principalPaid: Double
  var balance: Double
  var totalPayment: Double
  var insurancePaid: Double
  var duePaymentDate: String
  var paid: SchedulePaidInfo
  var suggestedMonthlyExtra: Double
}