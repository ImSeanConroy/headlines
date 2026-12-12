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
        HStack {
            Text(label)
                .font(.subheadline.weight(.medium))
            Spacer()
            Text(value)
                .font(mono ? .subheadline.monospacedDigit() : .subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

struct SettingsLinkRowView: View {
    
    let label: String
    let title: String
    let url: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline.weight(.medium))
            Spacer()
            Link(title, destination: URL(string: url)!)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    SettingsRowView(
        label: "Example",
        value: "Example",
        mono: false
    )
}

#Preview {
    SettingsLinkRowView(
        label: "Example",
        title: "Example",
        url: "www.imseanconroy.co.uk"
    )
}
