//
//  ImpactIcon.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ImpactIcon: View {
    
    let impact: Impact
    var size: CGFloat = 24

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(impact.color.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(impact.color.opacity(0.3), lineWidth: 0.5)
                )
                .frame(width: size, height: size)

            Image(systemName: impact.icon)
                .font(.system(size: size * 0.5, weight: .regular))
                .foregroundStyle(impact.color)
        }
    }
}

#Preview("High") {
    ImpactIcon(impact: .high)
}

#Preview("Medium") {
    ImpactIcon(impact: .medium)
}

#Preview("Low") {
    ImpactIcon(impact: .low)
}
