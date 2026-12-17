//
//  SettingsPreferencesView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsPreferencesView: View {

    @AppStorage(AppTheme.storageKey) private var appTheme: AppTheme = .system

    var body: some View {
        SettingsSection(title: "Preferences") {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Appearance")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(Theme.foreground)
                    Text("Light, dark or follow your device")
                        .font(.caption)
                        .foregroundStyle(Theme.mutedForeground)
                }

                Spacer(minLength: 0)

                Picker("Appearance", selection: $appTheme) {
                    ForEach(AppTheme.allCases) { theme in
                        Text(theme.title).tag(theme)
                    }
                }
                .pickerStyle(.menu)
                .labelsHidden()
                .tint(Theme.mutedForeground)
                .onChange(of: appTheme) { Haptics.light() }
            }
            .padding(.leading, 16)
            .padding(.trailing, 8)
            .padding(.vertical, 12)
        }
    }
}

#Preview {
    SettingsPreferencesView()
        .padding()
}
