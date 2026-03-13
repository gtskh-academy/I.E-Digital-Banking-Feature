//
//  SubscriptionTier.swift
//  TechXplore
//

import Foundation

enum SubscriptionTier: String, CaseIterable, Identifiable {
    case basic
    case essential
    case premium

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .basic: return "Basic"
        case .essential: return "Essential"
        case .premium: return "Premium"
        }
    }

    var monthlyPriceGEL: Int {
        switch self {
        case .basic: return 8
        case .essential: return 16
        case .premium: return 20
        }
    }

    var features: [String] {
        switch self {
        case .basic:
            return [
                "Declaration creation",
                "Autocalculated tax payment"
            ]
        case .essential:
            return [
                "Declaration creation",
                "Autocalculated tax payment",
                "I.E. status control (requesting and deletion)",
                "Monthly reports"
            ]
        case .premium:
            return [
                "Declaration creation",
                "Autocalculated tax payment",
                "I.E. status control (requesting and deletion)",
                "Monthly reports",
                "Scheduled declaration creation",
                "Multiple I.E. accounts"
            ]
        }
    }

    static let allFeatures: [String] = [
        "Declaration creation",
        "Autocalculated tax payment",
        "I.E. status control (requesting and deletion)",
        "Monthly reports",
        "Scheduled declaration creation",
        "Multiple I.E. accounts"
    ]

    func hasFeature(_ feature: String) -> Bool {
        features.contains(feature)
    }

    var priceDisplay: String {
        "\(monthlyPriceGEL) ₾ / month"
    }
}
