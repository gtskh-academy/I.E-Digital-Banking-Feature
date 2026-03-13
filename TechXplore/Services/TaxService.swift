//
//  TaxService.swift
//  TechXplore
//

import Foundation

protocol TaxServiceProtocol {
    func fetchTaxSummary() async throws -> TaxSummary
    func submitPayment() async throws
    func calculateTax(declarationId: Int) async throws -> DeclarationPrefillResponse
}

final class TaxService: TaxServiceProtocol {
    private let authService: AuthServiceProtocol
    private let companyId: Int

    init(authService: AuthServiceProtocol, companyId: Int = 1) {
        self.authService = authService
        self.companyId = companyId
    }

    func fetchTaxSummary() async throws -> TaxSummary {
        TaxSummary(
            amount: 0,
            currency: .gel,
            periodDescription: nil,
            explanation: nil
        )
    }

    func submitPayment() async throws {}

    func calculateTax(declarationId: Int) async throws -> DeclarationPrefillResponse {
        guard let token = authService.accessToken else {
            throw DeclarationError.unauthorized(message: "Session expired or invalid. Please log in again.")
        }
        return try await DeclarationAPIClient.calculateTax(
            companyId: companyId,
            declarationId: declarationId,
            accessToken: token
        )
    }
}

final class MockTaxService: TaxServiceProtocol {
    func fetchTaxSummary() async throws -> TaxSummary {
        try await Task.sleep(nanoseconds: 300_000_000)
        return TaxSummary(
            amount: 150.00,
            currency: .gel,
            periodDescription: "Current month",
            explanation: "Based on your declarations and income."
        )
    }

    func submitPayment() async throws {
        try await Task.sleep(nanoseconds: 500_000_000)
    }

    func calculateTax(declarationId: Int) async throws -> DeclarationPrefillResponse {
        try await Task.sleep(nanoseconds: 500_000_000)
        return DeclarationPrefillResponse(
            id: declarationId,
            companyId: 1,
            companyName: "Test Company LLC",
            month: 12,
            year: 2025,
            status: 0,
            createdAt: ISO8601DateFormatter().string(from: Date()),
            profitDistribution: nil,
            nonBusinessExpenses: nil,
            paymentsToExemptParties: nil,
            freeSupplyAndShortages: nil,
            excessRepresentationExpense: nil,
            loanAndCapitalLedger: nil,
            oldSystemTaxCredit: nil,
            oldSystemTaxCreditCorrections: nil,
            auditBasedTaxReduction: nil,
            gamblingTaxComputation: nil,
            taxComputation: TaxComputation(
                totalTaxableBase: 36500,
                exemptDistributions: 0,
                netTaxableAmount: 36500,
                taxRate: 0.15,
                grossTaxLiability: 6441.18,
                creditFromOldSystem: 0,
                creditFromForeignTax: 0,
                creditFromArticle309: 0,
                totalCredits: 0,
                taxAfterCredits: 6441.18,
                recoveredFromSecurityOrClaimSale: 0,
                recoveredFromLoanOrAdvanceReturn: 0,
                recoveredFromDepositGuaranteeRelease: 0,
                recoveredFromAuditCorrection: 0,
                totalTaxReduction: 0,
                taxDue: 6441.18,
                taxRefund: 0
            )
        )
    }
}
