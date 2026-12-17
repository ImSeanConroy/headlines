//
//  SettingsRowViews.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsRowView: View {

    let label: String
    let value: String
    var mono: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            Text(label)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Theme.foreground)
            Spacer(minLength: 0)
            Text(value)
                .font(mono ? .subheadline.monospacedDigit() : .subheadline)
                .foregroundStyle(Theme.mutedForeground)
                .multilineTextAlignment(.trailing)
        }
        .padding(16)
        .accessibilityElement(children: .combine)
    }
}

/// A tappable row that opens an external link.
struct SettingsLinkRowView: View {

    let label: String
    var detail: String? = nil
    let url: URL

    var body: some View {
        Link(destination: url) {
            HStack(spacing: 12) {
                Text(label)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.foreground)
                Spacer(minLength: 0)
                if let detail {
                    Text(detail)
                        .font(.subheadline)
                        .foregroundStyle(Theme.mutedForeground)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
                Image(systemName: "arrow.up.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.mutedForeground)
            }
            .padding(16)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack {
        SettingsRowView(label: "Example", value: "Example")
        SettingsLinkRowView(label: "Website", detail: "example.com", url: AppLinks.website)
    }
}
