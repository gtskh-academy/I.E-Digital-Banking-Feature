//
//  QuickActionButton.swift
//  TechXplore
//

import SwiftUI

struct QuickActionButton: View {
    let icon: String
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(Color.bankSurface)
                        .frame(width: 56, height: 56)

                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(Color.bankTextPrimary)
                }

                Text(label)
                    .font(.caption)
                    .foregroundColor(Color.bankTextPrimary)
            }
            .frame(width: 80)
        }
        .buttonStyle(.plain)
    }
}

/// Same appearance as QuickActionButton; use as NavigationLink label so the link receives the tap.
struct QuickActionLabel: View {
    let icon: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(Color.bankSurface)
                    .frame(width: 56, height: 56)

                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(Color.bankTextPrimary)
            }

            Text(label)
                .font(.caption)
                .foregroundColor(Color.bankTextPrimary)
        }
        .frame(width: 80)
    }
}

#Preview {
    HStack(spacing: 24) {
        QuickActionButton(icon: "doc.text", label: "Statements", action: {})
        QuickActionButton(icon: "pencil", label: "Rename", action: {})
    }
    .padding()
    .bankScreenBackground()
}
