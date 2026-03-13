//
//  TaxPaymentViewModel.swift
//  TechXplore
//

import Foundation

@Observable
final class TaxPaymentViewModel {
    var declarationIdText: String = ""
    var taxResult: DeclarationPrefillResponse?
    var isLoading = false
    var errorMessage: String?
    var showPaySuccess = false
    var showScheduledSuccess = false

    private let taxService: TaxServiceProtocol

    init(taxService: TaxServiceProtocol = MockTaxService(), prefillDeclarationId: Int? = nil) {
        self.taxService = taxService
        if let id = prefillDeclarationId {
            self.declarationIdText = "\(id)"
        }
    }

    func calculate() async {
        guard !isLoading else { return }
        errorMessage = nil
        taxResult = nil

        let trimmed = declarationIdText.trimmingCharacters(in: .whitespaces)
        guard let declarationId = Int(trimmed), declarationId > 0 else {
            errorMessage = "Please enter a valid declaration ID."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let result = try await taxService.calculateTax(declarationId: declarationId)
            await MainActor.run { taxResult = result }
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
            await MainActor.run { errorMessage = error.localizedDescription }
        }
    }

    func payTax() {
        showPaySuccess = true
    }

    func addScheduledPayment() {
        showScheduledSuccess = true
    }
}
