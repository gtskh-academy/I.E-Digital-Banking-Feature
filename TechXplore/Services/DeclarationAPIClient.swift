//
//  DeclarationAPIClient.swift
//  TechXplore
//

import Foundation

enum DeclarationAPIClient {
    static func createDeclaration(companyId: Int, month: Int, year: Int, accessToken: String) async throws -> DeclarationCreateResponse {
        let path = "/api/companies/\(companyId)/declarations"
        guard let url = URL(string: AppConfig.authBaseURL + path) else {
            throw DeclarationError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let body = DeclarationCreateRequest(month: month, year: year)
        request.httpBody = try JSONEncoder().encode(body)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw DeclarationError.network(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw DeclarationError.invalidResponse
        }

        switch http.statusCode {
        case 201:
            do {
                return try JSONDecoder().decode(DeclarationCreateResponse.self, from: data)
            } catch {
                throw DeclarationError.invalidResponse
            }

        case 409:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Declaration for this month and year already exists."
            throw DeclarationError.conflict(message: message)

        case 400:
            let decoded = try? JSONDecoder().decode(ValidationErrorResponse.self, from: data)
            let errors = decoded?.errors ?? [:]
            throw DeclarationError.validation(errors)

        case 401:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Session expired or invalid. Please log in again."
            throw DeclarationError.unauthorized(message: message)

        case 404:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Company or resource not found."
            throw DeclarationError.notFound(message: message)

        case 400...499:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Request failed."
            throw DeclarationError.badRequest(message: message)

        case 500...599:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Something went wrong. Please try again later."
            throw DeclarationError.serverError(message: message)

        default:
            throw DeclarationError.invalidResponse
        }
    }

    static func prefillFromBank(companyId: Int, declarationId: Int, accessToken: String) async throws -> DeclarationPrefillResponse {
        let path = "/api/companies/\(companyId)/declarations/\(declarationId)/prefill-from-bank"
        guard let url = URL(string: AppConfig.authBaseURL + path) else {
            throw DeclarationError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw DeclarationError.network(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw DeclarationError.invalidResponse
        }

        switch http.statusCode {
        case 200:
            do {
                return try JSONDecoder().decode(DeclarationPrefillResponse.self, from: data)
            } catch {
                throw DeclarationError.invalidResponse
            }

        case 401:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Session expired or invalid. Please log in again."
            throw DeclarationError.unauthorized(message: message)

        case 404:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Company or resource not found."
            throw DeclarationError.notFound(message: message)

        case 400...499:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Request failed."
            throw DeclarationError.badRequest(message: message)

        case 500...599:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Something went wrong. Please try again later."
            throw DeclarationError.serverError(message: message)

        default:
            throw DeclarationError.invalidResponse
        }
    }

    static func calculateTax(companyId: Int, declarationId: Int, accessToken: String) async throws -> DeclarationPrefillResponse {
        let path = "/api/companies/\(companyId)/declarations/\(declarationId)/calculate"
        guard let url = URL(string: AppConfig.authBaseURL + path) else {
            throw DeclarationError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw DeclarationError.network(error)
        }

        guard let http = response as? HTTPURLResponse else {
            throw DeclarationError.invalidResponse
        }

        switch http.statusCode {
        case 200:
            do {
                return try JSONDecoder().decode(DeclarationPrefillResponse.self, from: data)
            } catch {
                throw DeclarationError.invalidResponse
            }

        case 401:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Session expired or invalid. Please log in again."
            throw DeclarationError.unauthorized(message: message)

        case 404:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Company or resource not found."
            throw DeclarationError.notFound(message: message)

        case 400...499:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Request failed."
            throw DeclarationError.badRequest(message: message)

        case 500...599:
            let decoded = try? JSONDecoder().decode(AuthErrorResponse.self, from: data)
            let message = decoded?.message ?? "Something went wrong. Please try again later."
            throw DeclarationError.serverError(message: message)

        default:
            throw DeclarationError.invalidResponse
        }
    }
}
