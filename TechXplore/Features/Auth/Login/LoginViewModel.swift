//
//  LoginViewModel.swift
//  TechXplore
//

import Foundation

@Observable
final class LoginViewModel {
    var username: String = ""
    var password: String = ""
    var rememberMe: Bool = false
    var isLoading: Bool = false
    /// Single short message shown above the Login button (401 or generic summary for 400).
    var errorMessage: String?
    /// Raw validation errors per field key (Email, Password). UI shows only first error per field, shortened.
    var fieldErrors: [String: [String]] = [:]

    private let authService: AuthServiceProtocol

    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }

    func login() async {
        guard !isLoading else { return }
        errorMessage = nil
        fieldErrors = [:]
        isLoading = true
        defer { isLoading = false }

        do {
            try await authService.login(email: username.trimmingCharacters(in: .whitespacesAndNewlines), password: password)
        } catch let error as AuthError {
            await MainActor.run {
                switch error {
                case .incorrectCredentials:
                    errorMessage = "Incorrect email or password."
                case .validationErrors(let errors):
                    fieldErrors = errors
                    errorMessage = nil
                case .invalidResponse, .network:
                    errorMessage = "Something went wrong. Try again."
                }
            }
        } catch {
            await MainActor.run { errorMessage = "Something went wrong. Try again." }
        }
    }

    func clearErrors() {
        errorMessage = nil
        fieldErrors = [:]
    }

    /// One short error for the given field key (Email → Username, Password → Password). Nil if none.
    func shortError(forFieldKey key: String) -> String? {
        guard let list = fieldErrors[key], let first = list.first else { return nil }
        return Self.shorten(first)
    }

    /// Maps long API messages to short user-facing text so we don't show everything at once.
    private static func shorten(_ message: String) -> String {
        let lower = message.lowercased()
        if lower.contains("must not be empty") || lower.contains("empty") { return "Required" }
        if lower.contains("not a valid email") || lower.contains("valid email") { return "Invalid email" }
        if lower.contains("at least 8") || lower.contains("8 characters") { return "At least 8 characters" }
        if lower.contains("length") && lower.contains("password") { return "At least 8 characters" }
        if message.count > 40 { return String(message.prefix(37)) + "..." }
        return message
    }
}
