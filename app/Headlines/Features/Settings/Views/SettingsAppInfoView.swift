//
//  SettingsAppInfoView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SettingsAppInfoView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionLabelView(text: "App Information")

            VStack(spacing: 0) {
                SettingsRowView(
                    label: "Compatibility",
                    value: "iPhone & iPad"
                )
                Divider().padding(.vertical, 10)
                
                SettingsRowView(
                    label: "Developer",
                    value: "Sean Conroy"
                )
                Divider().padding(.vertical, 10)
                
                SettingsLinkRowView(
                    label: "Website",
                    title: "headlines.imseanconroy.co.uk",
                    url: "https://headlines.imseanconroy.co.uk"
                )
                Divider().padding(.vertical, 10)
                
                SettingsRowView(
                    label: "Version",
                    value: "\(versionText) (\(buildText))",
                    mono: true
                )
            }
            .innerCard()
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
}
