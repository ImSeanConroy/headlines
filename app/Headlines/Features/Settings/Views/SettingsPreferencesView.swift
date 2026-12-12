//
//  SettingsPreferencesView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsPreferencesView: View {
    
    @AppStorage("useSystemTheme") private var useSystemTheme = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionLabelView(text: "Preferences")

            Toggle(isOn: $useSystemTheme) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("System Theme")
                        .font(.subheadline.weight(.medium))
                    Text("Follow device light/dark mode setting")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .tint(.primary)
            .innerCard()
        }
    }
}

#Preview {
    SettingsPreferencesView()
}
