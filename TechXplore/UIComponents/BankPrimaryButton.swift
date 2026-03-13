//
//  BankPrimaryButton.swift
//  TechXplore
//

import SwiftUI

struct BankPrimaryButton: View {
    let title: String
    let action: () -> Void
    var isLoading: Bool = false

    var body: some View {
        Button(action: action) {
            Group {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .frame(maxWidth: .infinity)
                } else {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.vertical, 16)
        }
        .buttonStyle(.plain)
        .background(Color.bankAccent)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .disabled(isLoading)
        .accessibilityLabel(title)
        .accessibilityHint(isLoading ? "Download in progress" : "Double tap to activate")
    }
}

#Preview {
    VStack(spacing: 16) {
        BankPrimaryButton(title: "Download", action: {})
        BankPrimaryButton(title: "Download", action: {}, isLoading: true)
    }
    .padding()
    .bankScreenBackground()
}
