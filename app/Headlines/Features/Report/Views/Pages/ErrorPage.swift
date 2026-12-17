//
//  ErrorPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

/// Matches the web's `ErrorSection`.
struct ErrorPage: View {

    let message: String
    let onRetry: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SiteHeader()

            Spacer()

            VStack(spacing: 16) {
                ImpactIcon(impact: .high, size: 40)
                    .accessibilityHidden(true)

                VStack(spacing: 6) {
                    Text("Unable to load today’s outlook")
                        .font(.title3.weight(.medium))
                        .foregroundStyle(Theme.foreground)

                    Text("Something went wrong while fetching the latest reports. Please try again.")
                        .font(.subheadline)
                        .foregroundStyle(Theme.mutedForeground)
                }
                .multilineTextAlignment(.center)
                .frame(maxWidth: 320)

                Button {
                    Haptics.light()
                    onRetry()
                } label: {
                    Label("Try again", systemImage: "arrow.clockwise")
                        .labelStyle(.titleAndIcon)
                }
                .buttonStyle(.outline)
            }
            .frame(maxWidth: .infinity)

            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.background)
    }
}

#Preview {
    ErrorPage(
        message: "Example",
        onRetry: {}
    )
}
