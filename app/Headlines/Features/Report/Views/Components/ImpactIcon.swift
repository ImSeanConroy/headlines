//
//  ImpactIcon.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//
//  Shared with both widget extensions — keep dependencies to `Impact` only.
//

import SwiftUI

/// Square, tinted icon tile for an impact level.
struct ImpactIcon: View {

    let impact: Impact
    var size: CGFloat = 24

    var body: some View {
        let shape = RoundedRectangle(cornerRadius: size * 0.28, style: .continuous)

        Image(systemName: impact.icon)
            .font(.system(size: size * 0.45, weight: .semibold))
            .foregroundStyle(impact.color)
            .frame(width: size, height: size)
            .background(impact.fill, in: shape)
            .overlay(shape.strokeBorder(impact.border, lineWidth: 1))
            .accessibilityLabel("\(impact.label) impact")
    }
}

#Preview("High") {
    ImpactIcon(impact: .high, size: 40)
}

#Preview("Medium") {
    ImpactIcon(impact: .medium, size: 40)
}

#Preview("Low") {
    ImpactIcon(impact: .low, size: 40)
}
