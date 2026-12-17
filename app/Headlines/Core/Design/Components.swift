//
//  Components.swift
//  Headlines
//
//  Reusable building blocks matching the web frontend's cards and buttons.
//

import SwiftUI

// MARK: - Card surface

extension View {
    /// A flat, hairline-bordered card (the web's `Card` with `shadow-none`).
    func cardStyle(padding: CGFloat = 16) -> some View {
        self
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .strokeBorder(Theme.border, lineWidth: 1)
            )
    }
}

// MARK: - Buttons

/// Bordered button (the web's `variant="outline"`). Set `isSquare` for icon-only buttons.
struct OutlineButtonStyle: ButtonStyle {
    var isSquare = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.medium))
            .foregroundStyle(Theme.foreground)
            .padding(.horizontal, isSquare ? 0 : 16)
            .frame(width: isSquare ? Theme.controlHeight : nil, height: Theme.controlHeight)
            .background(configuration.isPressed ? Theme.muted : Theme.control)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.control, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Radius.control, style: .continuous)
                    .strokeBorder(Theme.border, lineWidth: 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: Theme.Radius.control, style: .continuous))
    }
}

/// Solid button for the main call to action (the web's default `Button`).
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.medium))
            .foregroundStyle(Theme.primaryForeground)
            .padding(.horizontal, 16)
            .frame(height: Theme.controlHeight)
            .background(Theme.primary.opacity(configuration.isPressed ? 0.9 : 1))
            .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.control, style: .continuous))
    }
}

extension ButtonStyle where Self == OutlineButtonStyle {
    static var outline: OutlineButtonStyle { OutlineButtonStyle() }
    static var outlineIcon: OutlineButtonStyle { OutlineButtonStyle(isSquare: true) }
}

extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primary: PrimaryButtonStyle { PrimaryButtonStyle() }
}

// MARK: - Brand header

/// Logo and wordmark, matching the web's `SiteHeader`.
struct SiteHeader: View {
    var body: some View {
        HStack(spacing: 10) {
            Image("Launch-Icon")
                .resizable()
                .aspectRatio(1, contentMode: .fit)
                .frame(width: 28, height: 28)
                .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                .accessibilityHidden(true)

            Text("Head\(Text("lines").foregroundStyle(Theme.mutedForeground))")
                .font(.title3.weight(.semibold))
                .foregroundStyle(Theme.foreground)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Headlines")
        .accessibilityAddTraits(.isHeader)
    }
}

#Preview("Components") {
    VStack(alignment: .leading, spacing: 16) {
        SiteHeader()
        Text("Card content").cardStyle()
        HStack {
            Button("Outline") {}.buttonStyle(.outline)
            Button { } label: { Image(systemName: "gearshape") }.buttonStyle(.outlineIcon)
            Button("Primary") {}.buttonStyle(.primary)
        }
    }
    .padding()
    .background(Theme.background)
}
