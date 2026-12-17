//
//  SettingsAboutView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsAboutView: View {

    var body: some View {
        SettingsSection(title: "About") {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .center, spacing: 14) {
                    Image("Launch-Icon")
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .frame(width: 48, height: 48)
                        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                        .accessibilityHidden(true)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Head\(Text("lines").foregroundStyle(Theme.mutedForeground))")
                            .font(.headline.weight(.semibold))
                            .foregroundStyle(Theme.foreground)
                        Text("Just the important stuff.")
                            .font(.subheadline)
                            .foregroundStyle(Theme.mutedForeground)
                    }
                }

                Text("Headlines are AI-generated summaries providing a quick overview of significant global developments, but they may omit context or later updates.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.mutedForeground)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    SettingsAboutView()
        .padding()
}
