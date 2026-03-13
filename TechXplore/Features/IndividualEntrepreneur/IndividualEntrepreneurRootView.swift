//
//  IndividualEntrepreneurRootView.swift
//  TechXplore
//

import SwiftUI

struct IndividualEntrepreneurRootView: View {
    var body: some View {
        List {
            Section {
                NavigationLink {
                    DeclarationCreationView()
                } label: {
                    Label("Declaration", systemImage: "doc.text")
                        .foregroundColor(Color.bankTextPrimary)
                }
                .listRowBackground(Color.bankSurface)
                .listRowSeparatorTint(Color.bankTextSecondary.opacity(0.3))

                NavigationLink {
                    TaxPaymentView()
                } label: {
                    Label("Pay taxes", systemImage: "creditcard")
                        .foregroundColor(Color.bankTextPrimary)
                }
                .listRowBackground(Color.bankSurface)
                .listRowSeparatorTint(Color.bankTextSecondary.opacity(0.3))

                NavigationLink {
                    IEStatusRequestPlaceholderView()
                } label: {
                    Label("IE status request", systemImage: "person.badge.clock")
                        .foregroundColor(Color.bankTextSecondary)
                }
                .listRowBackground(Color.bankSurface)
                .listRowSeparatorTint(Color.bankTextSecondary.opacity(0.3))
                .listRowSeparatorTint(Color.bankTextSecondary.opacity(0.3))
            } header: {
                Text("Individual Entrepreneur")
                    .foregroundColor(Color.bankTextSecondary)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .bankScreenBackground()
        .navigationTitle("Individual Entrepreneur")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        IndividualEntrepreneurRootView()
    }
}
