//
//  DeclarationPrefillResponse.swift
//  TechXplore
//

import Foundation

struct DeclarationPrefillResponse: Codable {
    let id: Int
    let companyId: Int
    let companyName: String?
    let month: Int
    let year: Int
    let status: Int
    let createdAt: String
    let profitDistribution: ProfitDistribution?
    let nonBusinessExpenses: NonBusinessExpenses?
    let paymentsToExemptParties: PaymentsToExemptParties?
    let freeSupplyAndShortages: FreeSupplyAndShortages?
    let excessRepresentationExpense: ExcessRepresentationExpense?
    let loanAndCapitalLedger: LoanAndCapitalLedger?
    let oldSystemTaxCredit: Double?
    let oldSystemTaxCreditCorrections: [Double]?
    let auditBasedTaxReduction: Double?
    let gamblingTaxComputation: Double?
    let taxComputation: TaxComputation?
}

struct ProfitDistribution: Codable {
    let dividendFromPreReformEarnings: Double?
    let dividendAfterSpecialStatusLoss: Double?
    let dividendFromInternationalCompanyStatus: Double?
    let dividendFromInvestmentCompanyToNonResident: Double?
    let totalDividend: Double?
    let permanentEstablishmentProfitWithdrawal: Double?
    let totalDistributed: Double?
    let tP_RelatedParty_MarketPriceExceedsRevenue: Double?
    let tP_RelatedParty_ExpenseExceedsMarketPrice: Double?
    let tP_ExemptParty_MarketPriceExceedsRevenue: Double?
    let tP_ExemptParty_ExpenseExceedsMarketPrice: Double?
    let tP_ControlledTransactionCorrection: Double?
    let transferPricingTotal: Double?
}

struct NonBusinessExpenses: Codable {
    let undocumentedExpense: Double?
    let expenseWithoutBusinessPurpose: Double?
    let otherNonBusinessExpense: Double?
    let total: Double?
}

struct PaymentsToExemptParties: Codable {
    let debtSecurityPurchaseFromExemptParty: Double?
    let penaltyPaidToExemptParty: Double?
    let advancePaidToExemptParty: Double?
    let loanOrClaimAcquisitionFromExemptParty: Double?
    let claimTransferLossToExemptParty: Double?
    let capitalContributionOrSharePurchaseInNonResident: Double?
    let loanToIndividualOrNonResidentPartner: Double?
    let bankLoanToQualifyingPartner: Double?
    let total: Double?
}

struct FreeSupplyAndShortages: Codable {
    let inventoryShortage: Double?
    let otherFreeSupply: Double?
    let total: Double?
}

struct ExcessRepresentationExpense: Codable {
    let actualRepresentationExpense: Double?
    let annualSalaryFund: Double?
    let annualRevenue: Double?
    let allowedLimit: Double?
    let excessAmount: Double?
}

struct LoanAndCapitalLedger: Codable {
    let loansGranted: LoanLedgerEntry?
    let loansReceived: LoanLedgerEntry?
    let companyCapital: LoanLedgerEntry?
    let capitalInOtherCompany: LoanLedgerEntry?
}

struct LoanLedgerEntry: Codable {
    let openingBalance: Double?
    let increase: Double?
    let increaseFromRevaluation: Double?
    let decrease: Double?
    let decreaseFromRevaluation: Double?
    let closingBalance: Double?
}

struct TaxComputation: Codable {
    let totalTaxableBase: Double?
    let exemptDistributions: Double?
    let netTaxableAmount: Double?
    let taxRate: Double?
    let grossTaxLiability: Double?
    let creditFromOldSystem: Double?
    let creditFromForeignTax: Double?
    let creditFromArticle309: Double?
    let totalCredits: Double?
    let taxAfterCredits: Double?
    let recoveredFromSecurityOrClaimSale: Double?
    let recoveredFromLoanOrAdvanceReturn: Double?
    let recoveredFromDepositGuaranteeRelease: Double?
    let recoveredFromAuditCorrection: Double?
    let totalTaxReduction: Double?
    let taxDue: Double?
    let taxRefund: Double?
}
