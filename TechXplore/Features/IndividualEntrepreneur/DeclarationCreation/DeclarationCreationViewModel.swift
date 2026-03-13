//
//  DeclarationCreationViewModel.swift
//  TechXplore
//

import Foundation

private let yearMin = 2020
private let yearMax = 2030

@Observable
final class DeclarationCreationViewModel {
    var selectedMonth: Int = Calendar.current.component(.month, from: Date())
    var selectedYear: Int = Calendar.current.component(.year, from: Date())
    var yearText: String = ""
    var isLoading = false
    var errorMessage: String?
    var fieldErrors: [String: [String]] = [:]
    var showSuccess = false
    /// Set on successful create; used to navigate to prefill review.
    var createdDeclarationId: Int?

    private let declarationService: DeclarationServiceProtocol

    init(declarationService: DeclarationServiceProtocol) {
        self.declarationService = declarationService
        self.yearText = "\(Calendar.current.component(.year, from: Date()))"
    }

    func continueCreation() async {
        guard !isLoading else { return }
        errorMessage = nil
        fieldErrors = [:]

        let trimmedYear = yearText.trimmingCharacters(in: .whitespaces)
        if trimmedYear.isEmpty {
            fieldErrors["Year"] = ["Year is required."]
        } else if let y = Int(trimmedYear) {
            selectedYear = y
        } else {
            fieldErrors["Year"] = ["Please enter a valid year."]
        }

        var hasValidationError = !fieldErrors.isEmpty
        if selectedMonth < 1 || selectedMonth > 12 {
            fieldErrors["Month"] = (fieldErrors["Month"] ?? []) + ["Month must be between 1 and 12."]
            hasValidationError = true
        }
        if selectedYear < yearMin || selectedYear > yearMax {
            fieldErrors["Year"] = (fieldErrors["Year"] ?? []) + ["Year must be between \(yearMin) and \(yearMax)."]
            hasValidationError = true
        }
        if hasValidationError { return }

        isLoading = true
        defer { isLoading = false }

        do {
            let response = try await declarationService.createDeclaration(month: selectedMonth, year: selectedYear)
            await MainActor.run {
                createdDeclarationId = response.id
                showSuccess = true
            }
        } catch let error as DeclarationError {
            await MainActor.run {
                switch error {
                case .conflict(let message):
                    errorMessage = message
                case .validation(let errors):
                    fieldErrors = errors
                    errorMessage = nil
                case .unauthorized(let message):
                    errorMessage = message
                case .notFound(let message):
                    errorMessage = message
                case .badRequest(let message):
                    errorMessage = message
                case .serverError(let message):
                    errorMessage = message
                case .network:
                    errorMessage = "Connection error. Check your network and try again."
                case .invalidResponse:
                    errorMessage = "Something went wrong. Please try again later."
                }
            }
        } catch {
            await MainActor.run { errorMessage = "Something went wrong. Please try again later." }
        }
    }

    func shortError(forFieldKey key: String) -> String? {
        guard let list = fieldErrors[key], let first = list.first else { return nil }
        return Self.shorten(first)
    }

    private static func shorten(_ message: String) -> String {
        let lower = message.lowercased()
        if lower.contains("month must be between") { return "Month must be between 1 and 12." }
        if lower.contains("year is required") { return "Year is required." }
        if lower.contains("valid year") { return "Please enter a valid year." }
        if lower.contains("year") && lower.contains("between") { return message }
        if message.count > 50 { return String(message.prefix(47)) + "..." }
        return message
    }
}
