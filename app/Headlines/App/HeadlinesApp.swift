//
//  HeadlinesApp.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI
import SwiftData

@main
struct HeadlinesApp: App {

    @AppStorage("hasOnboarded") private var hasOnboarded = false
    @AppStorage(AppTheme.storageKey) private var appTheme: AppTheme = .system

    init() {
        AppTheme.migrateLegacyPreference()
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if hasOnboarded {
                    ReportPage()
                } else {
                    OnboardingView {
                        hasOnboarded = true
                    }
                }
            }
            .background(Theme.background)
            .tint(Theme.foreground)
            .preferredColorScheme(appTheme.colorScheme)
        }
    }
}
