//
//  AuthErrorResponse.swift
//  TechXplore
//

import Foundation

struct AuthErrorResponse: Codable {
    let code: String?
    let message: String?
    let errors: [String]?
    let traceId: String?
}
