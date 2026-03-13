//
//  CardViewModel.swift
//  TechXplore
//

import Foundation

struct CardViewModel {
    var cardMaskedNumber: String { "**** **** **** 1234" }
    var cardholderName: String { "Test User" }
    var cardExpiry: String { "12/28" }
    var cardSubtitle: String { "Test IE account" }

    var availableAmount: String { "20.00" }
    var currencySymbol: String { "₾" }

    var gelAmount: String { "20.00" }
    var gelSymbol: String { "₾" }
    var usdAmount: String { "0.00" }
    var usdSymbol: String { "$" }
    var eurAmount: String { "0.00" }
    var eurSymbol: String { "€" }

    var accountNumber: String { "GE52TB7713245061100080" }
}
