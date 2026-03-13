//
//  AuthService.swift
//  TechXplore
//

import Foundation

private let accessTokenKey = "auth_accessToken"

@Observable
final class AuthService: AuthServiceProtocol {
    private(set) var isAuthenticated: Bool = false

    var accessToken: String? {
        UserDefaults.standard.string(forKey: accessTokenKey)
    }

    init() {
        isAuthenticated = (UserDefaults.standard.string(forKey: accessTokenKey) ?? "").isEmpty == false
    }

    func login(email: String, password: String) async throws {
        let response = try await AuthAPIClient.login(email: email, password: password)
        UserDefaults.standard.set(response.accessToken, forKey: accessTokenKey)
        await MainActor.run { isAuthenticated = true }
    }

    func logout() {
        UserDefaults.standard.removeObject(forKey: accessTokenKey)
        isAuthenticated = false
    }
}
