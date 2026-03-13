//
//  BankSecondaryButton.swift
//  TechXplore
//

import SwiftUI

struct BankSecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body)
                .foregroundColor(Color.bankAccent)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    BankSecondaryButton(title: "Clear", action: {})
        .padding()
        .bankScreenBackground()
}
