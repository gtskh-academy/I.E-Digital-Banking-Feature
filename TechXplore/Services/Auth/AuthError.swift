//
//  AuthError.swift
//  TechXplore
//

import Foundation

enum AuthError: Error {
    case incorrectCredentials(message: String)
    case validationErrors([String: [String]])
    case invalidResponse
    case network(Error)
}
