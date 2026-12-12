//
//  SettingsView.swift
//  Headlines
//
//  Created by GitHub Copilot on 05/08/2026.
//

import SwiftUI
import UIKit

struct SettingsView: View {
    
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    SettingsAboutView()
                    SettingsPreferencesView()
                    SettingsAppInfoView()
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
            .background(Color("Background"))
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Haptics.light()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .accessibilityLabel("Close Settings")
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
