//
//  SignalRow.swift
//  DailyReport
//
//  Created by Sean Conroy on 28/02/2026.
//

import SwiftUI

struct SignalRow: View {

    let item: NewsItem

    var body: some View {

        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.category.uppercased())
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text(item.headline)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)
            }

            Spacer()
            
            Image(systemName: item.impact.icon)
                .foregroundStyle(item.impact.color)
                .font(.system(size: 16, weight: .semibold))
                .padding(.horizontal, 4)
                .padding(.vertical, 4)
                .frame(width: 28)
                    .background(
                        Capsule()
                            .fill(item.impact.color.opacity(0.15))
                    )
                    .foregroundStyle(item.impact.color)

        }
        .padding(.vertical, 2)
    }
}

#Preview {
    SignalRow(item: NewsItem(
        category: "Climate",
        headline: "Severe flooding displaces thousands",
        impact: .medium)
    )
    .padding()
}
