//
//  ImpactBadge.swift
//  Headlines
//
//  Outline badge matching the web's `SignalIcon`, e.g. "⚠︎ High impact".
//

import SwiftUI

struct ImpactBadge: View {

    let impact: Impact
    /// Hide the text to show only the icon (used for decorative cards).
    var showsLabel = true

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: 6, style: .continuous)

        HStack(spacing: 4) {
            Image(systemName: impact.icon)
                .font(.system(size: 10, weight: .semibold))

            if showsLabel {
                Text("\(impact.label) impact")
                    .font(.caption.weight(.medium))
                    .lineLimit(1)
            }
        }
        .foregroundStyle(impact.color)
        .padding(.horizontal, showsLabel ? 8 : 6)
        .padding(.vertical, showsLabel ? 3 : 5)
        .background(impact.fill, in: shape)
        .overlay(shape.strokeBorder(impact.border, lineWidth: 1))
        .fixedSize()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(impact.label) impact")
    }
}

#Preview {
    VStack(spacing: 12) {
        ImpactBadge(impact: .high)
        ImpactBadge(impact: .medium)
        ImpactBadge(impact: .low)
        ImpactBadge(impact: .high, showsLabel: false)
    }
    .padding()
}
