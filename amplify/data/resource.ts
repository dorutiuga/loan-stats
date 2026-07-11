import { type ClientSchema, a, defineData } from "@aws-amplify/backend";
// import { loan } from "../functions/loan/resource";

/*== STEP 1 ===============================================================
The section below creates a Todo database table with a "content" field. Try
adding a new "isDone" field as a boolean. The authorization rule below
specifies that any user authenticated via an API key can "create", "read",
"update", and "delete" any "Todo" records.
=========================================================================*/
const schema = a.schema({
  PaymentMethod: a.enum(["DUE_DATE", "EARLY_PAYMENT"]),

  SchedulePaidInfo: a.customType({
    status: a.boolean().required(),
    paidMethod: a.ref("PaymentMethod").required(),
    paidDate: a.string().required(),
    paidAmount: a.float().required(),
  }),

  ScheduleDetails: a.customType({
    month: a.integer().required(),
    payment: a.float().required(),
    interestPaid: a.float().required(),
    principalPaid: a.float().required(),
    balance: a.float().required(),
    totalPayment: a.float().required(),
    insurancePaid: a.float().required(),
    duePaymentDate: a.string().required(),
    paid: a.ref("SchedulePaidInfo").required(),
    suggestedMonthlyExtra: a.float().required(),
  }),

  Payment: a.customType({
    id: a.id().required(),
    date: a.string().required(),
    amount: a.float().required(),
    monthIndex: a.integer().required(),
    paidMethod: a.ref("PaymentMethod").required(),
  }),

  LoanEndEarlyGoal: a.customType({
    years: a.integer().required(),
    targetMonths: a.integer().required(),
    suggestedMonthlyExtra: a.float().required(),
    updatedAt: a.string().required(),
  }),

  LoanStats: a.customType({
    principalPaid: a.float().required(),
    interestPaid: a.float().required(),
    interestSaved: a.float().required(),
    insurancePaid: a.float().required(),
    insuranceSaved: a.float().required(),
  }),

  Loan: a
    .model({
      loanName: a.string().required(),
      principal: a.float().required(),
      remainingPrincipal: a.float().required(),
      interest: a.float().required(),
      rateChangeAfter: a.integer().required(),
      newInterest: a.float().required(),
      insuranceType: a.string().required(),
      insuranceValue: a.float().required(),
      dueDate: a.integer().required(),
      totalMonths: a.integer().required(),
      remainingMonths: a.integer().required(),
      schedule: a.ref("ScheduleDetails").array().required(),
      currentMonthIndex: a.integer().required(),
      isActive: a.boolean().default(false).required(),
      startDate: a.string().required(),
      payments: a.ref("Payment").array().required(),
      endEarlyGoal: a.ref("LoanEndEarlyGoal").required(),
      loanStats: a.ref("LoanStats").required(),
    })
    .authorization((allow) => [allow.owner()]),

  // ----------------------
  // FUNCTIONS
  // ----------------------

  // loan: a
  //   .query()
  //   .arguments({
  //     loanId: a.string().required(),
  //     type: a.string().required(),
  //     payment: a.ref("Payment"),
  //     years: a.integer(),
  //     paymentId: a.string(),
  //     startDate: a.string(),
  //   })
  //   .returns(a.ref("Loan"))
  //   .authorization((allow) => [allow.authenticated()])
  //   .handler(a.handler.function(loan)),
});
// .authorization((allow) => [allow.resource(loan)]);

export type Schema = ClientSchema<typeof schema>;

export const data = defineData({
  schema,
  authorizationModes: {
    defaultAuthorizationMode: "userPool",
  },
});
