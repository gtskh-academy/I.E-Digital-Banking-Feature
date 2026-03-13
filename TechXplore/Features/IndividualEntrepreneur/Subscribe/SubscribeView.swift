//
//  SubscribeView.swift
//  TechXplore
//

import SwiftUI

struct SubscribeView: View {
    private let horizontalPadding: CGFloat = 20
    private let cardSpacing: CGFloat = 16

    var body: some View {
        GeometryReader { geometry in
            let cardWidth = min(320, geometry.size.width - (horizontalPadding * 2))
            let cardHeight = max(380, geometry.size.height * 0.72)

            ScrollView(.vertical) {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Choose your plan")
                        .font(.subheadline)
                        .foregroundColor(Color.bankTextSecondary)
                        .padding(.horizontal, horizontalPadding)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(alignment: .top, spacing: cardSpacing) {
                            ForEach(SubscriptionTier.allCases) { tier in
                                PlanCardView(tier: tier)
                                    .frame(width: cardWidth, height: cardHeight)
                            }
                        }
                        .padding(.horizontal, horizontalPadding)
                    }
                }
                .padding(.top, 24)
                .padding(.bottom, 32)
            }
        }
        .bankScreenBackground()
        .navigationTitle("Subscribe")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct PlanCardView: View {
    let tier: SubscriptionTier

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(tier.displayName)
                .font(.title2.bold())
                .foregroundColor(Color.bankTextPrimary)

            Text(tier.priceDisplay)
                .font(.body)
                .foregroundColor(Color.bankAccent)

            VStack(alignment: .leading, spacing: 10) {
                ForEach(SubscriptionTier.allFeatures, id: \.self) { feature in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: tier.hasFeature(feature) ? "checkmark.circle.fill" : "minus.circle")
                            .font(.subheadline)
                            .foregroundColor(tier.hasFeature(feature) ? Color.bankAccent : Color.bankTextSecondary.opacity(0.5))
                        Text(feature)
                            .font(.subheadline)
                            .foregroundColor(tier.hasFeature(feature) ? Color.bankTextSecondary : Color.bankTextSecondary.opacity(0.5))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .padding(20)
        .background(Color.bankSurface)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    NavigationStack {
        SubscribeView()
    }
}
