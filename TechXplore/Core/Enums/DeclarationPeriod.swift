//
//  DeclarationPeriod.swift
//  TechXplore
//

import Foundation

enum DeclarationPeriod: String, CaseIterable, Identifiable {
    case currentMonth = "Current month"
    case lastMonth = "Last month"

    var id: String { rawValue }
}
