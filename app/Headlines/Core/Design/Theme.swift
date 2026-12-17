//
//  Theme.swift
//  Headlines
//
//  Design tokens mirroring the web frontend's shadcn/ui "zinc" theme
//  (`frontend/src/index.css`) so the app and website look like one product.
//

import SwiftUI
import UIKit

enum Theme {

    // MARK: Colours

    /// Page background — white / zinc-950.
    static let background = Color(light: 0xFFFFFF, dark: 0x09090B)

    /// Raised surfaces such as cards and sheets — white / zinc-900.
    static let card = Color(light: 0xFFFFFF, dark: 0x18181B)

    /// Primary text — zinc-950 / zinc-50.
    static let foreground = Color(light: 0x09090B, dark: 0xFAFAFA)

    /// Secondary text — zinc-500 / zinc-400.
    static let mutedForeground = Color(light: 0x71717A, dark: 0xA1A1AA)

    /// Subtle fills (pressed states, skeletons) — zinc-100 / zinc-800.
    static let muted = Color(light: 0xF4F4F5, dark: 0x27272A)

    /// Hairline borders — zinc-200 / white at 10%.
    static let border = Color(
        light: UIColor(hex: 0xE4E4E7),
        dark: UIColor.white.withAlphaComponent(0.10)
    )

    /// Outline button fill — background / white at 4.5% (`dark:bg-input/30`).
    static let control = Color(
        light: UIColor(hex: 0xFFFFFF),
        dark: UIColor.white.withAlphaComponent(0.045)
    )

    /// Filled button background — zinc-900 / zinc-200.
    static let primary = Color(light: 0x18181B, dark: 0xE4E4E7)

    /// Text on filled buttons — zinc-50 / zinc-900.
    static let primaryForeground = Color(light: 0xFAFAFA, dark: 0x18181B)

    // MARK: Shape

    enum Radius {
        /// Buttons and badges (`rounded-md`).
        static let control: CGFloat = 8
        /// Cards and grouped containers (`rounded-xl`).
        static let card: CGFloat = 14
    }

    // MARK: Layout

    /// Height of buttons, kept at Apple's minimum tap target.
    static let controlHeight: CGFloat = 44
}

// MARK: - Appearance preference

/// The user's colour-scheme preference, matching the web theme toggle.
enum AppTheme: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    static let storageKey = "appTheme"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: "System"
        case .light:  "Light"
        case .dark:   "Dark"
        }
    }

    /// `nil` follows the device setting.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light:  .light
        case .dark:   .dark
        }
    }

    /// Earlier versions stored a `useSystemTheme` flag and forced dark mode otherwise.
    /// Carry that choice over once so existing users keep the look they had.
    static func migrateLegacyPreference(defaults: UserDefaults = .standard) {
        let legacyKey = "useSystemTheme"
        guard defaults.object(forKey: storageKey) == nil,
              defaults.bool(forKey: "hasOnboarded") else { return }

        let legacyTheme: AppTheme = defaults.bool(forKey: legacyKey) ? .system : .dark
        defaults.set(legacyTheme.rawValue, forKey: storageKey)
        defaults.removeObject(forKey: legacyKey)
    }
}
