//
//  DeclarationCreationView.swift
//  TechXplore
//

import SwiftUI

struct DeclarationCreationView: View {
    @State private var viewModel: DeclarationCreationViewModel
    @State private var navigationToPrefillId: Int?
    private let declarationService: DeclarationServiceProtocol
    private let authService: AuthServiceProtocol?

    init(declarationService: DeclarationServiceProtocol? = nil, authService: AuthServiceProtocol? = nil) {
        let service: DeclarationServiceProtocol = declarationService
            ?? (authService.map { DeclarationService(authService: $0) } ?? MockDeclarationService())
        _viewModel = State(initialValue: DeclarationCreationViewModel(declarationService: service))
        _navigationToPrefillId = State(initialValue: nil)
        self.declarationService = service
        self.authService = authService
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Create declaration")
                    .font(.title2.bold())
                    .foregroundColor(Color.bankTextPrimary)

                monthSection
                yearSection

                if viewModel.fieldErrors.isEmpty, let message = viewModel.errorMessage {
                    Text(message)
                        .font(.caption)
                        .foregroundColor(.red)
                }

                BankPrimaryButton(
                    title: "Continue",
                    action: { Task { await viewModel.continueCreation() } },
                    isLoading: viewModel.isLoading
                )
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 24)
        }
        .bankScreenBackground()
        .navigationTitle("Declaration")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Create declaration")
        .alert("Declaration created", isPresented: $viewModel.showSuccess) {
            Button("OK", role: .cancel) {
                viewModel.showSuccess = false
                navigationToPrefillId = viewModel.createdDeclarationId
            }
        } message: {
            Text("Declaration for \(viewModel.selectedMonth)/\(viewModel.selectedYear) is being created.")
        }
        .navigationDestination(item: $navigationToPrefillId) { declarationId in
            PrefillReviewView(declarationId: declarationId, declarationService: declarationService, authService: authService)
        }
    }

    private var monthSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Month")
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)

            Menu {
                ForEach(1...12, id: \.self) { month in
                    Button("\(month)") {
                        viewModel.selectedMonth = month
                    }
                }
            } label: {
                HStack {
                    Text("\(viewModel.selectedMonth)")
                        .font(.body)
                        .foregroundColor(Color.bankTextPrimary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(Color.bankTextSecondary)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.bankSurface)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            if let error = viewModel.shortError(forFieldKey: "Month") {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }

    private var yearSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Year")
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)

            TextField("Year", text: Binding(
                get: { viewModel.yearText },
                set: { viewModel.yearText = $0 }
            ))
                .font(.body)
                .foregroundColor(Color.bankTextPrimary)
                .keyboardType(.numberPad)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.bankSurface)
                .clipShape(RoundedRectangle(cornerRadius: 10))

            if let error = viewModel.shortError(forFieldKey: "Year") {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }
}

#Preview {
    NavigationStack {
        DeclarationCreationView()
    }
}
