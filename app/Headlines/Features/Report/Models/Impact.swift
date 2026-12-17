//
//  Models.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI
import UIKit

enum Impact: String, Codable {
    case high
    case medium
    case low
}

// Colours mirror the web's `signal-icon.tsx` (Tailwind red / orange / green):
// light mode uses -700 text on -50 fill with a -200 border; dark mode uses
// -400 text on -500 at 10% with a -500 at 30% border.
extension Impact {

    /// Text and icon colour.
    var color: Color {
        switch self {
        case .high:   Color(light: 0xB91C1C, dark: 0xF87171)
        case .medium: Color(light: 0xC2410C, dark: 0xFB923C)
        case .low:    Color(light: 0x15803D, dark: 0x4ADE80)
        }
    }

    /// Tinted fill behind badges and icon tiles.
    var fill: Color {
        Color(light: UIColor(hex: palette.light50), dark: UIColor(hex: palette.base500, alpha: 0.10))
    }

    /// Hairline border around badges and icon tiles.
    var border: Color {
        Color(light: UIColor(hex: palette.light200), dark: UIColor(hex: palette.base500, alpha: 0.30))
    }

    var label: String {
        switch self {
        case .high:   "High"
        case .medium: "Medium"
        case .low:    "Low"
        }
    }

    var icon: String {
        switch self {
        case .high:   "exclamationmark.triangle"
        case .medium: "exclamationmark.circle"
        case .low:    "checkmark.circle"
        }
    }

    private var palette: (light50: UInt32, light200: UInt32, base500: UInt32) {
        switch self {
        case .high:   (0xFEF2F2, 0xFECACA, 0xEF4444)
        case .medium: (0xFFF7ED, 0xFED7AA, 0xF97316)
        case .low:    (0xF0FDF4, 0xBBF7D0, 0x22C55E)
        }
    }
}
