//
//  BankCardView.swift
//  TechXplore
//

import SwiftUI

struct BankCardView: View {
    var maskedNumber: String = "**** **** **** 1234"
    var cardholderName: String = "Test User"
    var expiry: String = "12/28"
    var subtitle: String = "Test IE account"

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: "cpu")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.9))
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                Spacer()
                Image(systemName: "wave.3.right")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)

            Spacer(minLength: 24)

            Text(maskedNumber)
                .font(.system(.body, design: .monospaced))
                .tracking(2)
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.bottom, 8)

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(cardholderName.uppercased())
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                    Text(expiry)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
        .frame(height: 200)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.1, green: 0.2, blue: 0.5),
                    Color(red: 0.05, green: 0.15, blue: 0.4)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.15), lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Test IE account card, \(maskedNumber), \(cardholderName), expires \(expiry)")
    }
}

#Preview {
    BankCardView()
        .padding()
        .bankScreenBackground()
}
