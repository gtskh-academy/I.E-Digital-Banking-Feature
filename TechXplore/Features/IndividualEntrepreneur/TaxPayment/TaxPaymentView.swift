//
//  TaxPaymentView.swift
//  TechXplore
//

import SwiftUI

struct TaxPaymentView: View {
    @State private var viewModel: TaxPaymentViewModel

    init(taxService: TaxServiceProtocol? = nil, declarationId: Int? = nil) {
        _viewModel = State(initialValue: TaxPaymentViewModel(taxService: taxService ?? MockTaxService(), prefillDeclarationId: declarationId))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                declarationIdSection

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)
                }

                if let message = viewModel.errorMessage {
                    Text(message)
                        .font(.caption)
                        .foregroundColor(.red)
                }

                if let result = viewModel.taxResult {
                    taxBreakdownSection(result)
                    actionsSection
                }
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 24)
        }
        .bankScreenBackground()
        .navigationTitle("Pay taxes")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Pay taxes")
        .alert("Payment submitted", isPresented: $viewModel.showPaySuccess) {
            Button("OK", role: .cancel) { viewModel.showPaySuccess = false }
        } message: {
            Text("Your tax payment has been submitted.")
        }
        .alert("Scheduled payment added", isPresented: $viewModel.showScheduledSuccess) {
            Button("OK", role: .cancel) { viewModel.showScheduledSuccess = false }
        } message: {
            Text("Scheduled payment has been added.")
        }
    }

    private var declarationIdSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Declaration ID")
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
            TextField("", text: Binding(
                get: { viewModel.declarationIdText },
                set: { viewModel.declarationIdText = $0 }
            ))
            .font(.body)
            .foregroundColor(Color.bankTextPrimary)
            .keyboardType(.numberPad)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.bankSurface)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            BankPrimaryButton(
                title: "Get tax",
                action: { Task { await viewModel.calculate() } },
                isLoading: viewModel.isLoading
            )
        }
    }

    private func taxBreakdownSection(_ result: DeclarationPrefillResponse) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tax breakdown")
                .font(.headline)
                .foregroundColor(Color.bankTextPrimary)

            VStack(alignment: .leading, spacing: 8) {
                breakdownRow("Declaration ID", value: "\(result.id)")
                breakdownRow("Company", value: result.companyName ?? "—")
                breakdownRow("Period", value: "\(result.month) / \(result.year)")
                if let tax = result.taxComputation {
                    breakdownRow("Tax due", value: formatTaxAmount(tax.taxDue) + " ₾")
                    breakdownRow("Tax refund", value: formatTaxAmount(tax.taxRefund) + " ₾")
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.bankSurface)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private func breakdownRow(_ label: String, value: String) -> some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)
            Spacer()
            Text(value)
                .font(.subheadline)
                .foregroundColor(Color.bankTextPrimary)
        }
    }

    private var actionsSection: some View {
        VStack(spacing: 12) {
            BankPrimaryButton(title: "Pay tax", action: { viewModel.payTax() })
            BankSecondaryButton(title: "Add scheduled payment", action: { viewModel.addScheduledPayment() })
        }
    }

    private func formatTaxAmount(_ value: Double?) -> String {
        guard let v = value else { return "0.00" }
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: v)) ?? String(format: "%.2f", v)
    }
}

#Preview {
    NavigationStack {
        TaxPaymentView()
    }
}
