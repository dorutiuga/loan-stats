// swiftlint:disable all
import Amplify
import Foundation

extension LoanStats {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case principalPaid
    case interestPaid
    case interestSaved
    case insurancePaid
    case insuranceSaved
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let loanStats = LoanStats.keys
    
    model.listPluralName = "LoanStats"
    model.syncPluralName = "LoanStats"
    
    model.fields(
      .field(loanStats.principalPaid, is: .required, ofType: .double),
      .field(loanStats.interestPaid, is: .required, ofType: .double),
      .field(loanStats.interestSaved, is: .required, ofType: .double),
      .field(loanStats.insurancePaid, is: .required, ofType: .double),
      .field(loanStats.insuranceSaved, is: .required, ofType: .double)
    )
    }
}