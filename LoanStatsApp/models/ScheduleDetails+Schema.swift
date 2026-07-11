// swiftlint:disable all
import Amplify
import Foundation

extension ScheduleDetails {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case month
    case payment
    case interestPaid
    case principalPaid
    case balance
    case totalPayment
    case insurancePaid
    case duePaymentDate
    case paid
    case suggestedMonthlyExtra
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let scheduleDetails = ScheduleDetails.keys
    
    model.listPluralName = "ScheduleDetails"
    model.syncPluralName = "ScheduleDetails"
    
    model.fields(
      .field(scheduleDetails.month, is: .required, ofType: .int),
      .field(scheduleDetails.payment, is: .required, ofType: .double),
      .field(scheduleDetails.interestPaid, is: .required, ofType: .double),
      .field(scheduleDetails.principalPaid, is: .required, ofType: .double),
      .field(scheduleDetails.balance, is: .required, ofType: .double),
      .field(scheduleDetails.totalPayment, is: .required, ofType: .double),
      .field(scheduleDetails.insurancePaid, is: .required, ofType: .double),
      .field(scheduleDetails.duePaymentDate, is: .required, ofType: .string),
      .field(scheduleDetails.paid, is: .required, ofType: .embedded(type: SchedulePaidInfo.self)),
      .field(scheduleDetails.suggestedMonthlyExtra, is: .required, ofType: .double)
    )
    }
}