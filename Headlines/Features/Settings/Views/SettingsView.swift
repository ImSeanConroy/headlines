//
//  SettingsView.swift
//  Headlines
//
//  Created by GitHub Copilot on 05/08/2026.
//

import SwiftUI
import UIKit

private enum AppSettingsKey {
    static let showTopSummary = "showTopSummary"
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("useSystemTheme") private var useSystemTheme = false

    var body: some View {
        NavigationStack {
            List {
                Section("About") {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .center, spacing: 12) {
                            Group {
                                if let appIconImage {
                                    Image(uiImage: appIconImage)
                                        .resizable()
                                } else {
                                    Image(systemName: "newspaper.fill")
                                        .resizable()
                                        .padding(12)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .aspectRatio(1, contentMode: .fit)
                            .frame(width: 52, height: 52)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                            VStack(alignment: .leading, spacing: 3) {
                                Text("Headlines")
                                    .font(.headline)
                                Text("Just the important stuff.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer(minLength: 0)
                        }

                        Text("Headlines are AI-generated summaries providing a quick overview of significant global developments, but they may omit context or later updates.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.vertical, 2)
                }

                Section("Preferences") {
                    Toggle("Use system theme", isOn: $useSystemTheme)
                }

                Section("App Information") {
                    LabeledContent("Compatibility") {
                        Text("iPhone & iPad")
                    }

                    LabeledContent("Developer") {
                        Text("Sean Conroy")
                    }

                    LabeledContent("Website") {
                        Link("imseanconroy.co.uk", destination: URL(string: "https://imseanconroy.co.uk")!)
                    }

                    LabeledContent("Version") {
                        Text("\(versionText) (build \(buildText))")
                            .monospacedDigit()
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Haptics.light()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                    .accessibilityLabel("Close Settings")
                }
            }
        }
    }

    private var versionText: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-"
    }

    private var buildText: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "-"
    }

    private var appIconImage: UIImage? {
        guard
            let icons = Bundle.main.infoDictionary?["CFBundleIcons"] as? [String: Any],
            let primaryIcon = icons["CFBundlePrimaryIcon"] as? [String: Any],
            let iconFiles = primaryIcon["CFBundleIconFiles"] as? [String],
            let iconName = iconFiles.last
        else {
            return nil
        }

        return UIImage(named: iconName)
    }
}

#Preview {
    SettingsView()
}
