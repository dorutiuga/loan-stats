// swiftlint:disable all
import Amplify
import Foundation

public struct SchedulePaidInfo: Embeddable {
  var status: Bool
  var paidMethod: PaymentMethod
  var paidDate: String
  var paidAmount: Double
}