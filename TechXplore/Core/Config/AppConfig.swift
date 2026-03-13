//
//  AppConfig.swift
//  TechXplore
//

import Foundation

enum AppConfig {
    /// Base URL for banking API (placeholder until backend is ready).
    static var apiBaseURL: String { "https://api.example.com" }

    /// Auth API base URL (no trailing slash). Login path appended in AuthAPIClient.
    static var authBaseURL: String { "http://lb-euc1-techxplore-965502894.eu-central-1.elb.amazonaws.com:8080" }

    /// Login path (appended to authBaseURL).
    static var authLoginPath: String { "/api/Auth/login" }

    /// Declarations path: POST to create (companyId in path). No trailing slash.
    static var declarationsPath: String { "/api/companies/1/declarations" }

    /// Whether to use mock services. Set to false when real backend is integrated.
    static var useMockServices: Bool { true }
}
