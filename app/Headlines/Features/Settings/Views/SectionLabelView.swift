//
//  SectionLabelView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

/// Small uppercase heading above a settings group (web: `text-xs uppercase tracking-wide`).
struct SectionLabelView: View {

    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(.caption.weight(.medium))
            .foregroundStyle(Theme.mutedForeground)
            .kerning(0.6)
            .accessibilityAddTraits(.isHeader)
    }
}

/// A labelled group of rows inside one bordered container, separated by
/// full-width dividers (web: `divide-y rounded-xl border`).
struct SettingsSection<Content: View>: View {

    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionLabelView(text: title)

            VStack(spacing: 0) {
                Group(subviews: content()) { rows in
                    ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                        if index > 0 {
                            Rectangle()
                                .fill(Theme.border)
                                .frame(height: 1)
                        }
                        row
                    }
                }
            }
            .cardStyle(padding: 0)
        }
    }
}

#Preview {
    SettingsSection(title: "Example") {
        Text("First").padding(16)
        Text("Second").padding(16)
    }
    .padding()
}
