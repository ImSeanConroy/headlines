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
    @AppStorage("useSystemTheme") private var useSystemTheme = false
    
    var body: some Scene {
        WindowGroup {
            Group {
                if hasOnboarded {
                    FeedView()
                } else {
                    OnboardingView {
                        hasOnboarded = true
                    }
                }
            }
            .preferredColorScheme(useSystemTheme ? nil : ColorScheme.dark)
        }
    }
}
