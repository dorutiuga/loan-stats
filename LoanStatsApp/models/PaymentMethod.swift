// swiftlint:disable all
import Amplify
import Foundation

public enum PaymentMethod: String, EnumPersistable {
  case dueDate = "DUE_DATE"
  case earlyPayment = "EARLY_PAYMENT"
}