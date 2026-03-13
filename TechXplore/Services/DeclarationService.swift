//
//  DeclarationService.swift
//  TechXplore
//

import Foundation

protocol DeclarationServiceProtocol {
    func createDeclaration(month: Int, year: Int) async throws -> DeclarationCreateResponse
    func prefillFromBank(declarationId: Int) async throws -> DeclarationPrefillResponse
}

final class DeclarationService: DeclarationServiceProtocol {
    private let authService: AuthServiceProtocol
    private let companyId: Int

    init(authService: AuthServiceProtocol, companyId: Int = 1) {
        self.authService = authService
        self.companyId = companyId
    }

    func createDeclaration(month: Int, year: Int) async throws -> DeclarationCreateResponse {
        guard let token = authService.accessToken else {
            throw DeclarationError.unauthorized(message: "Session expired or invalid. Please log in again.")
        }
        return try await DeclarationAPIClient.createDeclaration(
            companyId: companyId,
            month: month,
            year: year,
            accessToken: token
        )
    }

    func prefillFromBank(declarationId: Int) async throws -> DeclarationPrefillResponse {
        guard let token = authService.accessToken else {
            throw DeclarationError.unauthorized(message: "Session expired or invalid. Please log in again.")
        }
        return try await DeclarationAPIClient.prefillFromBank(
            companyId: companyId,
            declarationId: declarationId,
            accessToken: token
        )
    }
}

final class MockDeclarationService: DeclarationServiceProtocol {
    func createDeclaration(month: Int, year: Int) async throws -> DeclarationCreateResponse {
        try await Task.sleep(nanoseconds: 800_000_000)
        return DeclarationCreateResponse(
            id: 1,
            companyId: 1,
            companyName: "Test Company LLC",
            month: month,
            year: year,
            status: 0,
            taxDue: nil,
            taxRefund: nil,
            createdAt: ISO8601DateFormatter().string(from: Date())
        )
    }

    func prefillFromBank(declarationId: Int) async throws -> DeclarationPrefillResponse {
        try await Task.sleep(nanoseconds: 500_000_000)
        return DeclarationPrefillResponse(
            id: declarationId,
            companyId: 1,
            companyName: "Test Company LLC",
            month: 12,
            year: 2025,
            status: 0,
            createdAt: ISO8601DateFormatter().string(from: Date()),
            profitDistribution: ProfitDistribution(
                dividendFromPreReformEarnings: 0,
                dividendAfterSpecialStatusLoss: 0,
                dividendFromInternationalCompanyStatus: 0,
                dividendFromInvestmentCompanyToNonResident: 15000,
                totalDividend: 15000,
                permanentEstablishmentProfitWithdrawal: 0,
                totalDistributed: 15000,
                tP_RelatedParty_MarketPriceExceedsRevenue: 0,
                tP_RelatedParty_ExpenseExceedsMarketPrice: 0,
                tP_ExemptParty_MarketPriceExceedsRevenue: 0,
                tP_ExemptParty_ExpenseExceedsMarketPrice: 0,
                tP_ControlledTransactionCorrection: 0,
                transferPricingTotal: 0
            ),
            nonBusinessExpenses: NonBusinessExpenses(
                undocumentedExpense: 800,
                expenseWithoutBusinessPurpose: 0,
                otherNonBusinessExpense: 0,
                total: 800
            ),
            paymentsToExemptParties: PaymentsToExemptParties(
                debtSecurityPurchaseFromExemptParty: 0,
                penaltyPaidToExemptParty: 0,
                advancePaidToExemptParty: 5000,
                loanOrClaimAcquisitionFromExemptParty: 0,
                claimTransferLossToExemptParty: 3000,
                capitalContributionOrSharePurchaseInNonResident: 0,
                loanToIndividualOrNonResidentPartner: 0,
                bankLoanToQualifyingPartner: 0,
                total: 8000
            ),
            freeSupplyAndShortages: FreeSupplyAndShortages(
                inventoryShortage: 0,
                otherFreeSupply: 0,
                total: 0
            ),
            excessRepresentationExpense: ExcessRepresentationExpense(
                actualRepresentationExpense: 25200,
                annualSalaryFund: 320000,
                annualRevenue: 1250000,
                allowedLimit: 12500,
                excessAmount: 12700
            ),
            loanAndCapitalLedger: LoanAndCapitalLedger(
                loansGranted: LoanLedgerEntry(openingBalance: 10000, increase: 3000, increaseFromRevaluation: 0, decrease: 0, decreaseFromRevaluation: 0, closingBalance: 13000),
                loansReceived: LoanLedgerEntry(openingBalance: 10000, increase: 57000, increaseFromRevaluation: 0, decrease: 23000, decreaseFromRevaluation: 0, closingBalance: 44000),
                companyCapital: LoanLedgerEntry(openingBalance: 0, increase: 0, increaseFromRevaluation: nil, decrease: 0, decreaseFromRevaluation: nil, closingBalance: 0),
                capitalInOtherCompany: LoanLedgerEntry(openingBalance: 0, increase: 0, increaseFromRevaluation: nil, decrease: 0, decreaseFromRevaluation: nil, closingBalance: 0)
            ),
            oldSystemTaxCredit: nil,
            oldSystemTaxCreditCorrections: [],
            auditBasedTaxReduction: nil,
            gamblingTaxComputation: nil,
            taxComputation: TaxComputation(
                totalTaxableBase: 0,
                exemptDistributions: 0,
                netTaxableAmount: 0,
                taxRate: 0.15,
                grossTaxLiability: 0,
                creditFromOldSystem: 0,
                creditFromForeignTax: 0,
                creditFromArticle309: 0,
                totalCredits: 0,
                taxAfterCredits: 0,
                recoveredFromSecurityOrClaimSale: 0,
                recoveredFromLoanOrAdvanceReturn: 0,
                recoveredFromDepositGuaranteeRelease: 0,
                recoveredFromAuditCorrection: 0,
                totalTaxReduction: 0,
                taxDue: 0,
                taxRefund: 0
            )
        )
    }
}
