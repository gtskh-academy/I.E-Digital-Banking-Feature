//
//  PeriodDropdown.swift
//  TechXplore
//

import SwiftUI

struct PeriodDropdown<T: Hashable & Identifiable>: View where T: RawRepresentable, T.RawValue == String {
    @Binding var selection: T
    let label: String
    let options: [T]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.subheadline)
                .foregroundColor(Color.bankTextSecondary)

            Menu {
                ForEach(options, id: \.id) { option in
                    Button(option.rawValue) {
                        selection = option
                    }
                }
            } label: {
                HStack {
                    Text(selection.rawValue)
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
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var period: DeclarationPeriod = .currentMonth
        var body: some View {
            PeriodDropdown(
                selection: $period,
                label: "Period",
                options: DeclarationPeriod.allCases
            )
            .padding()
            .bankScreenBackground()
        }
    }
    return PreviewWrapper()
}
