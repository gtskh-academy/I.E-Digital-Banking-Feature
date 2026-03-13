//
//  InfoBanner.swift
//  TechXplore
//

import SwiftUI

struct InfoBanner: View {
    let message: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.body)
                .foregroundColor(Color.bankAccent)

            Text(message)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
        .padding(16)
        .background(Color.bankSurface)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Information: \(message)")
    }
}

#Preview {
    InfoBanner(message: "You can download a maximum of 1 year's statement.")
        .padding()
        .bankScreenBackground()
}
