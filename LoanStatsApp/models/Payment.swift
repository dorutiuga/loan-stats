// swiftlint:disable all
import Amplify
import Foundation

public struct Payment: Embeddable {
  var id: String
  var date: String
  var amount: Double
  var monthIndex: Int
  var paidMethod: PaymentMethod
}