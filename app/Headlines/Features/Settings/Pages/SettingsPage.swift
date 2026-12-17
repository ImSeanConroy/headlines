//
//  SettingsView.swift
//  Headlines
//
//  Created by GitHub Copilot on 05/08/2026.
//

import SwiftUI

/// Matches the web's Preferences dialog: a title, description and close
/// button above grouped, hairline-bordered sections.
struct SettingsView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                header
                SettingsAboutView()
                SettingsPreferencesView()
                SettingsFAQView()
                SettingsAppInfoView()

                Text("© \(Date.now.formatted(.dateTime.year())) Headlines")
                    .font(.caption)
                    .foregroundStyle(Theme.mutedForeground.opacity(0.7))
                    .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 32)
            .iPadReadableContent(maxWidth: 640)
        }
        .scrollIndicators(.hidden)
        .background(Theme.card)
        .presentationBackground(Theme.card)
        .presentationDragIndicator(.visible)
    }

    private var header: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Settings")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Theme.foreground)
                    .accessibilityAddTraits(.isHeader)
                Text("Manage your preferences and access help, support and app information.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.mutedForeground)
            }

            Spacer(minLength: 0)

            Button {
                Haptics.light()
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Theme.mutedForeground)
                    .frame(width: 32, height: 32)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close Settings")
        }
    }
}

#Preview {
    SettingsView()
}
