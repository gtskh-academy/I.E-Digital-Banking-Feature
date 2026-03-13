//
//  AuthServiceProtocol.swift
//  TechXplore
//

import Foundation

protocol AuthServiceProtocol {
    var isAuthenticated: Bool { get }
    /// Stored JWT for authenticated API calls (e.g. declarations). Nil when not logged in.
    var accessToken: String? { get }
    func login(email: String, password: String) async throws
    func logout()
}
