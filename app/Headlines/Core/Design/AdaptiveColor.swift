//
//  AdaptiveColor.swift
//  Headlines
//
//  Helpers for defining light/dark colours in code. This file is also a member
//  of both widget extensions (it is shared with `Impact.swift`), so keep it
//  free of app-only dependencies.
//

import SwiftUI
import UIKit

extension UIColor {
    /// Creates a colour from a 24-bit RGB hex value, e.g. `0x09090B`.
    convenience init(hex: UInt32, alpha: CGFloat = 1) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: alpha
        )
    }
}

extension Color {
    /// A colour that resolves differently in light and dark mode.
    init(light: UIColor, dark: UIColor) {
        self.init(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
    }

    /// A colour that resolves differently in light and dark mode, from hex values.
    init(light: UInt32, dark: UInt32) {
        self.init(light: UIColor(hex: light), dark: UIColor(hex: dark))
    }
}
