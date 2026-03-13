//
//  ValidationErrorResponse.swift
//  TechXplore
//

import Foundation

struct ValidationErrorResponse: Codable {
    let type: String?
    let title: String?
    let status: Int?
    let errors: [String: [String]]?
    let traceId: String?
}
