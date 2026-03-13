//
//  DeclarationCreateResponse.swift
//  TechXplore
//

import Foundation

struct DeclarationCreateResponse: Codable {
    let id: Int
    let companyId: Int
    let companyName: String?
    let month: Int
    let year: Int
    let status: Int
    let taxDue: Double?
    let taxRefund: Double?
    let createdAt: String
}
