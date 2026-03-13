//
//  AuthAPIClient.swift
//  TechXplore
//

import Foundation

enum AuthAPIClient {
    static func login(email: String, password: String) async throws -> LoginResponse {
        guard let url = URL(string: AppConfig.authBaseURL + AppConfig.authLoginPath) else {
            throw AuthError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let body = LoginRequest(email: email, password: password)
        request.httpBody = try JSONEncoder().encode(body)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw AuthError.network(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw AuthError.invalidResponse
        }

        switch http.statusCode {
        case 200:
            do {
                return try JSONDecoder().decode(LoginResponse.self, from: data)
            } catch {
                throw AuthError.invalidResponse
            }

        case 401:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Incorrect email or password."
            throw AuthError.incorrectCredentials(message: message)

        case 400:
            let decoded = try? JSONDecoder().decode(ValidationErrorResponse.self, from: data)
            let errors = decoded?.errors ?? [:]
            throw AuthError.validationErrors(errors)

        default:
            throw AuthError.invalidResponse
        }
    }
}
