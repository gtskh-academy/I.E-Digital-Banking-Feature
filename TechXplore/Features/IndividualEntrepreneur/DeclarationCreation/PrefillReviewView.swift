//
//  PrefillReviewView.swift
//  TechXplore
//

import SwiftUI
import UIKit

struct PrefillReviewView: View {
    @State private var viewModel: PrefillReviewViewModel
    @State private var showSubmitDialog = false
    @State private var showCopiedFeedback = false
    @State private var navigateToPayTaxId: Int?

    private let declarationId: Int
    private let authService: AuthServiceProtocol?

    init(declarationId: Int, declarationService: DeclarationServiceProtocol, authService: AuthServiceProtocol? = nil) {
        self.declarationId = declarationId
        self.authService = authService
        _viewModel = State(initialValue: PrefillReviewViewModel(declarationId: declarationId, declarationService: declarationService))
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let message = viewModel.errorMessage {
                VStack(spacing: 16) {
                    Text(message)
                        .font(.body)
                        .foregroundColor(Color.bankTextSecondary)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let response = viewModel.prefillResponse {
                TabView {
                    page1Prefilled(response)
                    page2OptionalEditable
                }
                .tabViewStyle(.page(indexDisplayMode: .automatic))
            }
        }
        .bankScreenBackground()
        .navigationTitle("Review declaration")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.loadPrefill() }
        .sheet(isPresented: $showSubmitDialog) {
            submitDialogContent
        }
        .navigationDestination(item: $navigateToPayTaxId) { id in
            TaxPaymentView(
                taxService: authService.map { TaxService(authService: $0) } ?? MockTaxService(),
                declarationId: id
            )
        }
        .alert("Copied", isPresented: $showCopiedFeedback) {
            Button("OK", role: .cancel) { showCopiedFeedback = false }
        } message: {
            Text("Declaration ID copied to clipboard.")
        }
    }

    private var submitDialogContent: some View {
        VStack(spacing: 24) {
            Text("Declaration submitted")
                .font(.headline)
                .foregroundColor(Color.bankTextPrimary)

            Text("Declaration ID: \(declarationId)")
                .font(.body)
                .foregroundColor(Color.bankTextSecondary)

            VStack(spacing: 12) {
                Button {
                    UIPasteboard.general.string = "\(declarationId)"
                    showCopiedFeedback = true
                } label: {
                    Text("Copy declaration ID")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .background(Color.bankAccent)
                .clipShape(RoundedRectangle(cornerRadius: 10))

                Button {
                    showSubmitDialog = false
                    navigateToPayTaxId = declarationId
                } label: {
                    Text("Pay tax for this declaration")
                        .font(.headline)
                        .foregroundColor(Color.bankTextPrimary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .background(Color.bankSurface)
                .clipShape(RoundedRectangle(cornerRadius: 10))

                Button("Dismiss") {
                    showSubmitDialog = false
                }
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
            }
            .padding(.horizontal, 28)
        }
        .padding(.vertical, 32)
        .frame(maxWidth: .infinity)
        .background(Color.bankBackground)
    }

    private func page1Prefilled(_ r: DeclarationPrefillResponse) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Prefilled from bank (read-only)")
                    .font(.subheadline)
                    .foregroundColor(Color.bankTextSecondary)
                sectionTitle("Declaration")
                disabledFilledRow("Company", value: r.companyName ?? "—")
                disabledFilledRow("Period", value: "\(r.month) / \(r.year)")

                if r.taxComputation != nil {
                    sectionTitle("Tax summary")
                    if let tax = r.taxComputation {
                        disabledFilledRow("Tax due", value: format(tax.taxDue))
                        disabledFilledRow("Tax refund", value: format(tax.taxRefund))
                        disabledFilledRow("Total taxable base", value: format(tax.totalTaxableBase))
                        disabledFilledRow("Net taxable amount", value: format(tax.netTaxableAmount))
                        disabledFilledRow("Gross tax liability", value: format(tax.grossTaxLiability))
                        disabledFilledRow("Tax after credits", value: format(tax.taxAfterCredits))
                        disabledFilledRow("Exempt distributions", value: format(tax.exemptDistributions))
                        disabledFilledRow("Credit from foreign tax", value: format(tax.creditFromForeignTax))
                        disabledFilledRow("Credit from Article 309", value: format(tax.creditFromArticle309))
                    }
                }

                if let p = r.profitDistribution {
                    sectionTitle("Profit distribution")
                    disabledFilledRow("Total dividend", value: format(p.totalDividend))
                    disabledFilledRow("Total distributed", value: format(p.totalDistributed))
                    disabledFilledRow("Transfer pricing total", value: format(p.transferPricingTotal))
                }

                if let n = r.nonBusinessExpenses {
                    sectionTitle("Non-business expenses")
                    disabledFilledRow("Undocumented expense", value: format(n.undocumentedExpense))
                    disabledFilledRow("Expense without business purpose", value: format(n.expenseWithoutBusinessPurpose))
                    disabledFilledRow("Other non-business expense", value: format(n.otherNonBusinessExpense))
                    disabledFilledRow("Total", value: format(n.total))
                }

                if let p = r.paymentsToExemptParties {
                    sectionTitle("Payments to exempt parties")
                    disabledFilledRow("Total", value: format(p.total))
                }

                if let f = r.freeSupplyAndShortages {
                    sectionTitle("Free supply & shortages")
                    disabledFilledRow("Inventory shortage", value: format(f.inventoryShortage))
                    disabledFilledRow("Other free supply", value: format(f.otherFreeSupply))
                    disabledFilledRow("Total", value: format(f.total))
                }

                if let e = r.excessRepresentationExpense {
                    sectionTitle("Excess representation")
                    disabledFilledRow("Actual representation expense", value: format(e.actualRepresentationExpense))
                    disabledFilledRow("Allowed limit", value: format(e.allowedLimit))
                    disabledFilledRow("Excess amount", value: format(e.excessAmount))
                }

                if let ledger = r.loanAndCapitalLedger {
                    sectionTitle("Loan & capital")
                    if let g = ledger.loansGranted { disabledFilledRow("Loans granted (closing)", value: format(g.closingBalance)) }
                    if let rec = ledger.loansReceived { disabledFilledRow("Loans received (closing)", value: format(rec.closingBalance)) }
                }
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 24)
        }
    }

    private var page2OptionalEditable: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                sectionTitle("Optional fields")
                Text("Edit only if these apply to you.")
                    .font(.subheadline)
                    .foregroundColor(Color.bankTextSecondary)

                editableRow(
                    label: "Inventory shortage",
                    text: Binding(get: { viewModel.inventoryShortageText }, set: { viewModel.inventoryShortageText = $0 }),
                    warning: "Only fill if a shortage occurred."
                )
                editableRow(
                    label: "Expense without business purpose",
                    text: Binding(get: { viewModel.expenseWithoutBusinessPurposeText }, set: { viewModel.expenseWithoutBusinessPurposeText = $0 }),
                    warning: "Only fill if you have expenses without a business purpose."
                )
                editableRow(
                    label: "Other non-business expense",
                    text: Binding(get: { viewModel.otherNonBusinessExpenseText }, set: { viewModel.otherNonBusinessExpenseText = $0 }),
                    warning: "Only fill if you have other non-business expenses."
                )
                editableRow(
                    label: "Exempt distributions",
                    text: Binding(get: { viewModel.exemptDistributionsText }, set: { viewModel.exemptDistributionsText = $0 }),
                    warning: "Only fill if you have exempt distributions."
                )
                editableRow(
                    label: "Credit from foreign tax",
                    text: Binding(get: { viewModel.creditFromForeignTaxText }, set: { viewModel.creditFromForeignTaxText = $0 }),
                    warning: "Only fill if you have foreign tax credit."
                )
                editableRow(
                    label: "Credit from Article 309",
                    text: Binding(get: { viewModel.creditFromArticle309Text }, set: { viewModel.creditFromArticle309Text = $0 }),
                    warning: "Only fill if you have tax credits from before 2017."
                )

                BankPrimaryButton(title: "Submit", action: { showSubmitDialog = true })
                    .padding(.top, 16)
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 24)
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundColor(Color.bankTextPrimary)
    }

    private func disabledFilledRow(_ label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
            TextField("", text: .constant(value))
                .font(.body)
                .foregroundColor(Color.bankTextSecondary)
                .disabled(true)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.bankSurface)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    private func editableRow(label: String, text: Binding<String>, warning: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
            ZStack(alignment: .leading) {
                TextField("", text: text)
                    .font(.body)
                    .foregroundColor(Color.bankTextPrimary)
                    .keyboardType(.decimalPad)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.bankSurface)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                WhiteZeroPlaceholder(value: text)
            }
            Text(warning)
                .font(.caption)
                .foregroundColor(Color.bankTextSecondary)
        }
    }

    private func format(_ value: Double?) -> String {
        guard let v = value else { return "—" }
        return "\(Int(v))"
    }
}

private struct WhiteZeroPlaceholder: View {
    @Binding var value: String

    var body: some View {
        if value.isEmpty {
            Text("0")
                .font(.body)
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
        }
    }
}

#Preview {
    NavigationStack {
        PrefillReviewView(declarationId: 1, declarationService: MockDeclarationService())
    }
}
