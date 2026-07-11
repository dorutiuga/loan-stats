// swiftlint:disable all
import Amplify
import Foundation

public struct LoanStats: Embeddable {
  var principalPaid: Double
  var interestPaid: Double
  var interestSaved: Double
  var insurancePaid: Double
  var insuranceSaved: Double
}