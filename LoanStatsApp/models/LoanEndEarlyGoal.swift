// swiftlint:disable all
import Amplify
import Foundation

public struct LoanEndEarlyGoal: Embeddable {
  var years: Int
  var targetMonths: Int
  var suggestedMonthlyExtra: Double
  var updatedAt: String
}