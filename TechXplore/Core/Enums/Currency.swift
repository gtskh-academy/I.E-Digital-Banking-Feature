//
//  Currency.swift
//  TechXplore
//

import Foundation

enum Currency: String, CaseIterable, Identifiable {
    case gel = "GEL"
    case usd = "USD"
    case eur = "EUR"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .gel: return "₾"
        case .usd: return "$"
        case .eur: return "€"
        }
    }
}
