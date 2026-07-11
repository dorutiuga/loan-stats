// swiftlint:disable all
import Amplify
import Foundation

extension SchedulePaidInfo {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case status
    case paidMethod
    case paidDate
    case paidAmount
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let schedulePaidInfo = SchedulePaidInfo.keys
    
    model.listPluralName = "SchedulePaidInfos"
    model.syncPluralName = "SchedulePaidInfos"
    
    model.fields(
      .field(schedulePaidInfo.status, is: .required, ofType: .bool),
      .field(schedulePaidInfo.paidMethod, is: .required, ofType: .enum(type: PaymentMethod.self)),
      .field(schedulePaidInfo.paidDate, is: .required, ofType: .string),
      .field(schedulePaidInfo.paidAmount, is: .required, ofType: .double)
    )
    }
}