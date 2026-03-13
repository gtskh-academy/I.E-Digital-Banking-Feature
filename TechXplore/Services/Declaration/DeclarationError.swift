//
//  DeclarationError.swift
//  TechXplore
//

import Foundation

enum DeclarationError: Error {
    case conflict(message: String)
    case validation([String: [String]])
    case unauthorized(message: String)
    case notFound(message: String)
    case badRequest(message: String)
    case serverError(message: String)
    case network(Error)
    case invalidResponse
}
