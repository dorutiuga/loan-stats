// swiftlint:disable all
import Amplify
import Foundation

extension Payment {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case id
    case date
    case amount
    case monthIndex
    case paidMethod
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let payment = Payment.keys
    
    model.listPluralName = "Payments"
    model.syncPluralName = "Payments"
    
    model.fields(
      .field(payment.id, is: .required, ofType: .string),
      .field(payment.date, is: .required, ofType: .string),
      .field(payment.amount, is: .required, ofType: .double),
      .field(payment.monthIndex, is: .required, ofType: .int),
      .field(payment.paidMethod, is: .required, ofType: .enum(type: PaymentMethod.self))
    )
    }
}