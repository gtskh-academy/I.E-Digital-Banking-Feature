//
//  CardView.swift
//  TechXplore
//

import SwiftUI
import UIKit

struct CardView: View {
    let authService: AuthServiceProtocol
    private let viewModel = CardViewModel()
    @State private var showCopied = false
    @State private var showShareSheet = false

    private let horizontalInset: CGFloat = 20
    private let sectionHorizontalPadding: CGFloat = 16

    var body: some View {
        ScrollView {
            HStack(spacing: 0) {
                Spacer(minLength: horizontalInset)

                VStack(alignment: .leading, spacing: 0) {
                    cardCarousel
                        .padding(.horizontal, 32)
                        .padding(.bottom, 24)

                    bankSectionDivider

                    availableBalanceSection
                        .padding(.vertical, 16)
                        .padding(.horizontal, 32)

                    bankSectionDivider

                    accountNumberSection
                        .padding(.vertical, 16)
                        .padding(.horizontal, 32)

                    bankSectionDivider

                    addToWalletSection
                        .padding(.vertical, 16)
                        .padding(.horizontal, 32)

                    bankSectionDivider

                    quickActionsSection
                        .padding(.horizontal, 24)
                        .padding(.top, 20)
                        .padding(.bottom, 32)
                }

                Spacer(minLength: horizontalInset)
            }
            .padding(.top, 16)
        }
        .bankScreenBackground()
        .navigationTitle("Card")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Copied", isPresented: $showCopied) {
            Button("OK", role: .cancel) { showCopied = false }
        } message: {
            Text("Account number copied to clipboard.")
        }
        .sheet(isPresented: $showShareSheet) {
            shareSheet
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Card and account")
    }

    private var bankSectionDivider: some View {
        Rectangle()
            .fill(Color.bankTextSecondary.opacity(0.25))
            .frame(height: 1)
    }

    private var cardCarousel: some View {
        VStack(spacing: 12) {
            BankCardView(
                maskedNumber: viewModel.cardMaskedNumber,
                cardholderName: viewModel.cardholderName,
                expiry: viewModel.cardExpiry,
                subtitle: viewModel.cardSubtitle
            )
            .padding(.horizontal, 4)

            HStack(spacing: 6) {
                Circle()
                    .fill(Color.bankAccent)
                    .frame(width: 8, height: 8)
            }
        }
    }

    private var availableBalanceSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer(minLength: 10)

            Text("Available")
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)

            Spacer(minLength: 6)

            Text("\(viewModel.availableAmount) \(viewModel.currencySymbol)")
                .font(.title.bold())
                .foregroundColor(Color.bankTextPrimary)

            Spacer(minLength: 8)

            HStack(spacing: 6) {
                (Text(viewModel.gelAmount).foregroundColor(Color.bankTextPrimary)
                    + Text(" " + viewModel.gelSymbol).foregroundColor(Color.bankTextSecondary))
                    .font(.caption)
                (Text(viewModel.usdAmount).foregroundColor(Color.bankTextPrimary)
                    + Text(" " + viewModel.usdSymbol).foregroundColor(Color.bankTextSecondary))
                    .font(.caption)
                (Text(viewModel.eurAmount).foregroundColor(Color.bankTextPrimary)
                    + Text(" " + viewModel.eurSymbol).foregroundColor(Color.bankTextSecondary))
                    .font(.caption)
            }

            Spacer(minLength: 10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var accountNumberSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer(minLength: 10)

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 6) {
                        Text("Account Number")
                            .font(.subheadline)
                            .foregroundColor(Color.bankTextSecondary)
                        Button {
                            copyAccountNumber()
                        } label: {
                            Image(systemName: "doc.on.doc")
                                .font(.caption)
                                .foregroundColor(Color.bankTextPrimary)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Copy account number")
                    }

                    Spacer(minLength: 6)

                    Text(viewModel.accountNumber)
                        .font(.subheadline)
                        .foregroundColor(Color.bankTextPrimary)
                }

                Spacer()

                Button("Share") {
                    showShareSheet = true
                }
                .font(.subheadline)
                .foregroundColor(Color.bankAccent)
                .buttonStyle(.plain)
                .accessibilityLabel("Share account number")
            }

            Spacer(minLength: 10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var addToWalletSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Spacer(minLength: 10)

            HStack {
                Text("Add to Apple Wallet")
                    .font(.subheadline)
                    .foregroundColor(Color.bankTextPrimary)

                Spacer()

                Button {
                    // Mock: no real PassKit
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "wallet.pass")
                            .font(.caption)
                        Text("Add to Wallet")
                            .font(.caption)
                    }
                    .foregroundColor(Color.bankTextPrimary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.bankSurface)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }

            Spacer(minLength: 10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var quickActionsSection: some View {
        HStack(spacing: 24) {
            NavigationLink {
                DeclarationCreationView(authService: authService)
            } label: {
                QuickActionLabel(icon: "doc.text", label: "Declaration")
            }
            .buttonStyle(.plain)

            NavigationLink {
                TaxPaymentView(taxService: TaxService(authService: authService))
            } label: {
                QuickActionLabel(icon: "creditcard", label: "Pay taxes")
            }
            .buttonStyle(.plain)

            NavigationLink {
                IEStatusRequestPlaceholderView()
            } label: {
                QuickActionLabel(icon: "person.badge.clock", label: "IE status")
            }
            .buttonStyle(.plain)

            NavigationLink {
                SubscribeView()
            } label: {
                QuickActionLabel(icon: "star.circle", label: "Subscribe")
            }
            .buttonStyle(.plain)
        }
    }

    private var shareSheet: some View {
        let text = viewModel.accountNumber
        return ShareSheetView(activityItems: [text])
    }

    private func copyAccountNumber() {
        UIPasteboard.general.string = viewModel.accountNumber
        showCopied = true
    }
}

private struct ShareSheetView: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    NavigationStack {
        CardView(authService: AuthService())
    }
}
