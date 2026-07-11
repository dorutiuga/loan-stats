// swiftlint:disable all
import Amplify
import Foundation

extension LoanEndEarlyGoal {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case years
    case targetMonths
    case suggestedMonthlyExtra
    case updatedAt
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let loanEndEarlyGoal = LoanEndEarlyGoal.keys
    
    model.listPluralName = "LoanEndEarlyGoals"
    model.syncPluralName = "LoanEndEarlyGoals"
    
    model.fields(
      .field(loanEndEarlyGoal.years, is: .required, ofType: .int),
      .field(loanEndEarlyGoal.targetMonths, is: .required, ofType: .int),
      .field(loanEndEarlyGoal.suggestedMonthlyExtra, is: .required, ofType: .double),
      .field(loanEndEarlyGoal.updatedAt, is: .required, ofType: .string)
    )
    }
}