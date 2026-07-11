// swiftlint:disable all
import Amplify
import Foundation

extension Loan {
  // MARK: - CodingKeys 
   public enum CodingKeys: String, ModelKey {
    case id
    case loanName
    case principal
    case remainingPrincipal
    case interest
    case rateChangeAfter
    case newInterest
    case insuranceType
    case insuranceValue
    case dueDate
    case totalMonths
    case remainingMonths
    case schedule
    case currentMonthIndex
    case isActive
    case startDate
    case payments
    case endEarlyGoal
    case loanStats
    case createdAt
    case updatedAt
  }
  
  public static let keys = CodingKeys.self
  //  MARK: - ModelSchema 
  
  public static let schema = defineSchema { model in
    let loan = Loan.keys
    
    model.authRules = [
      rule(allow: .owner, ownerField: "owner", identityClaim: "cognito:username", provider: .userPools, operations: [.create, .update, .delete, .read])
    ]
    
    model.listPluralName = "Loans"
    model.syncPluralName = "Loans"
    
    model.attributes(
      .primaryKey(fields: [loan.id])
    )
    
    model.fields(
      .field(loan.id, is: .required, ofType: .string),
      .field(loan.loanName, is: .required, ofType: .string),
      .field(loan.principal, is: .required, ofType: .double),
      .field(loan.remainingPrincipal, is: .required, ofType: .double),
      .field(loan.interest, is: .required, ofType: .double),
      .field(loan.rateChangeAfter, is: .required, ofType: .int),
      .field(loan.newInterest, is: .required, ofType: .double),
      .field(loan.insuranceType, is: .required, ofType: .string),
      .field(loan.insuranceValue, is: .required, ofType: .double),
      .field(loan.dueDate, is: .required, ofType: .int),
      .field(loan.totalMonths, is: .required, ofType: .int),
      .field(loan.remainingMonths, is: .required, ofType: .int),
      .field(loan.schedule, is: .required, ofType: .embeddedCollection(of: ScheduleDetails.self)),
      .field(loan.currentMonthIndex, is: .required, ofType: .int),
      .field(loan.isActive, is: .required, ofType: .bool),
      .field(loan.startDate, is: .required, ofType: .string),
      .field(loan.payments, is: .required, ofType: .embeddedCollection(of: Payment.self)),
      .field(loan.endEarlyGoal, is: .required, ofType: .embedded(type: LoanEndEarlyGoal.self)),
      .field(loan.loanStats, is: .required, ofType: .embedded(type: LoanStats.self)),
      .field(loan.createdAt, is: .optional, isReadOnly: true, ofType: .dateTime),
      .field(loan.updatedAt, is: .optional, isReadOnly: true, ofType: .dateTime)
    )
    }
    public class Path: ModelPath<Loan> { }
    
    public static var rootPath: PropertyContainerPath? { Path() }
}

extension Loan: ModelIdentifiable {
  public typealias IdentifierFormat = ModelIdentifierFormat.Default
  public typealias IdentifierProtocol = DefaultModelIdentifier<Self>
}
extension ModelPath where ModelType == Loan {
  public var id: FieldPath<String>   {
      string("id") 
    }
  public var loanName: FieldPath<String>   {
      string("loanName") 
    }
  public var principal: FieldPath<Double>   {
      double("principal") 
    }
  public var remainingPrincipal: FieldPath<Double>   {
      double("remainingPrincipal") 
    }
  public var interest: FieldPath<Double>   {
      double("interest") 
    }
  public var rateChangeAfter: FieldPath<Int>   {
      int("rateChangeAfter") 
    }
  public var newInterest: FieldPath<Double>   {
      double("newInterest") 
    }
  public var insuranceType: FieldPath<String>   {
      string("insuranceType") 
    }
  public var insuranceValue: FieldPath<Double>   {
      double("insuranceValue") 
    }
  public var dueDate: FieldPath<Int>   {
      int("dueDate") 
    }
  public var totalMonths: FieldPath<Int>   {
      int("totalMonths") 
    }
  public var remainingMonths: FieldPath<Int>   {
      int("remainingMonths") 
    }
  public var currentMonthIndex: FieldPath<Int>   {
      int("currentMonthIndex") 
    }
  public var isActive: FieldPath<Bool>   {
      bool("isActive") 
    }
  public var startDate: FieldPath<String>   {
      string("startDate") 
    }
  public var createdAt: FieldPath<Temporal.DateTime>   {
      datetime("createdAt") 
    }
  public var updatedAt: FieldPath<Temporal.DateTime>   {
      datetime("updatedAt") 
    }
}