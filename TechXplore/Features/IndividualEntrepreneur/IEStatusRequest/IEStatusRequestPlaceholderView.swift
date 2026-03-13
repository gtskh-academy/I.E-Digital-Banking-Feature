//
//  IEStatusRequestPlaceholderView.swift
//  TechXplore
//

import SwiftUI

struct IEStatusRequestPlaceholderView: View {
    private let horizontalPadding: CGFloat = 24
    private let warningMessage = "You need to activate subscription to use this feature."

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                warningBanner
                    .padding(.bottom, 8)

                disabledActionButton(title: "Requesting I.E. status")
                disabledActionButton(title: "Requesting I.E. status deletion")
                disabledActionButton(title: "Open RS portal")
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.top, 24)
            .padding(.bottom, 32)
        }
        .bankScreenBackground()
        .navigationTitle("IE status")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityLabel("IE status, subscription required")
    }

    private var warningBanner: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.body)
                .foregroundColor(Color.bankTextSecondary)

            Text(warningMessage)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
        .padding(16)
        .background(Color.bankSurface)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Warning: subscription required to use this feature")
    }

    private func disabledActionButton(title: String) -> some View {
        Button {} label: {
            Text(title)
                .font(.headline)
                .foregroundColor(Color.bankTextSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
        }
        .buttonStyle(.plain)
        .background(Color.bankSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .disabled(true)
    }
}

#Preview {
    NavigationStack {
        IEStatusRequestPlaceholderView()
    }
}
