//
//  SettingsAppInfoView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsAppInfoView: View {

    var body: some View {
        SettingsSection(title: "App Information") {
            SettingsRowView(label: "Compatibility", value: "iPhone & iPad")
            SettingsRowView(label: "Developer", value: "Sean Conroy")
            SettingsRowView(label: "Version", value: "\(versionText) (\(buildText))", mono: true)
            // Placeholders: these point at a dummy App Store ID until the app is listed.
            SettingsLinkRowView(label: "Rate Headlines", detail: "App Store", url: AppLinks.rateApp)
            SettingsLinkRowView(label: "View on the App Store", url: AppLinks.appStore)
            SettingsLinkRowView(label: "Website", detail: AppLinks.website.host(), url: AppLinks.website)
            SettingsLinkRowView(label: "Terms of Use", url: AppLinks.terms)
            SettingsLinkRowView(label: "Privacy Policy", url: AppLinks.privacy)
            SettingsLinkRowView(label: "GitHub", url: AppLinks.sourceCode)
        }
    }

    private var versionText: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-"
    }

    private var buildText: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "-"
    }
}

#Preview {
    SettingsAppInfoView()
        .padding()
}
