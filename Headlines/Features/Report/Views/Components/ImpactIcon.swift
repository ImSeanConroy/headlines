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
                .fill(impact.iconBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(impact.iconBorder, lineWidth: 0.5)
                )
                .frame(width: size, height: size)

            Image(systemName: impact.iconName)
                .font(.system(size: size * 0.5, weight: .regular))
                .foregroundStyle(impact.iconColor)
        }
    }
}

extension Impact {
    var iconName: String {
        switch self {
        case .high:   "exclamationmark.triangle"
        case .medium: "exclamationmark.circle"
        case .low:    "checkmark.circle"
        }
    }

    var iconColor: Color {
        switch self {
        case .high:   Color("ImpactHigh")
        case .medium: Color("ImpactMedium")
        case .low:    Color("ImpactLow")
//        case .high:   Color(red: 0.8,  green: 0.1,  blue: 0.1)
//        case .medium: Color(red: 0.85, green: 0.45, blue: 0.1)
//        case .low:    Color(red: 0.15, green: 0.65, blue: 0.25)
        }
    }

    var iconBackground: Color {
        iconColor.opacity(0.1)
    }

    var iconBorder: Color {
        iconColor.opacity(0.3)
    }
}

#Preview {
    ImpactIcon(impact: .high)
}
