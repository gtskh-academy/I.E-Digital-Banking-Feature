//
//  PrefillReviewViewModel.swift
//  TechXplore
//

import Foundation

@Observable
final class PrefillReviewViewModel {
    let declarationId: Int
    var prefillResponse: DeclarationPrefillResponse?
    var isLoading = false
    var errorMessage: String?

    var inventoryShortageText: String = ""
    var expenseWithoutBusinessPurposeText: String = ""
    var otherNonBusinessExpenseText: String = ""
    var exemptDistributionsText: String = ""
    var creditFromForeignTaxText: String = ""
    var creditFromArticle309Text: String = ""

    private let declarationService: DeclarationServiceProtocol

    init(declarationId: Int, declarationService: DeclarationServiceProtocol) {
        self.declarationId = declarationId
        self.declarationService = declarationService
    }

    func loadPrefill() async {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let response = try await declarationService.prefillFromBank(declarationId: declarationId)
            await MainActor.run {
                prefillResponse = response
                inventoryShortageText = formatOptional(response.freeSupplyAndShortages?.inventoryShortage)
                expenseWithoutBusinessPurposeText = formatOptional(response.nonBusinessExpenses?.expenseWithoutBusinessPurpose)
                otherNonBusinessExpenseText = formatOptional(response.nonBusinessExpenses?.otherNonBusinessExpense)
                exemptDistributionsText = formatOptional(response.taxComputation?.exemptDistributions)
                creditFromForeignTaxText = formatOptional(response.taxComputation?.creditFromForeignTax)
                creditFromArticle309Text = formatOptional(response.taxComputation?.creditFromArticle309)
            }
        } catch let error as DeclarationError {
            await MainActor.run {
                switch error {
                case .conflict(let message): errorMessage = message
                case .validation: errorMessage = "Validation error."
                case .unauthorized(let message): errorMessage = message
                case .notFound(let message): errorMessage = message
                case .badRequest(let message): errorMessage = message
                case .serverError(let message): errorMessage = message
                case .network: errorMessage = "Connection error. Check your network and try again."
                case .invalidResponse: errorMessage = "Something went wrong. Please try again later."
                }
            }
        } catch {
            await MainActor.run { errorMessage = "Something went wrong. Please try again later." }
        }
    }

    private func formatOptional(_ value: Double?) -> String {
        guard let v = value else { return "" }
        return v == 0 ? "0" : "\(Int(v))"
    }
}
