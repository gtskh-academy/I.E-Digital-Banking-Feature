//
//  CurrencyPillGroup.swift
//  TechXplore
//

import SwiftUI

struct CurrencyPillGroup: View {
    @Binding var selection: Currency
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)

            HStack(spacing: 12) {
                ForEach(Currency.allCases) { currency in
                    Button {
                        selection = currency
                    } label: {
                        Text(currency.rawValue)
                            .accessibilityLabel("\(currency.rawValue), \(selection == currency ? "selected" : "not selected")")
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(selection == currency ? .white : Color.bankTextSecondary)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                    }
                    .buttonStyle(.plain)
                    .background(selection == currency ? Color.bankAccent : Color.bankSurface)
                    .clipShape(Capsule())
                }
            }
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var currency: Currency = .gel
        var body: some View {
            CurrencyPillGroup(selection: $currency, label: "Select currency")
                .padding()
                .bankScreenBackground()
        }
    }
    return PreviewWrapper()
}
