//
//  LoadingPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

/// Skeleton that mirrors the loaded layout so nothing jumps when data arrives,
/// matching the web's `LoadingSection`.
struct LoadingPage: View {

    @State private var isPulsing = false

    var body: some View {
        FeedView(feed: .sample, onRefresh: {})
            .redacted(reason: .placeholder)
            .opacity(isPulsing ? 0.45 : 1)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .overlay {
                // Single element so VoiceOver announces the state instead of placeholder text.
                Color.clear
                    .accessibilityElement()
                    .accessibilityLabel("Loading today’s outlook")
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                    isPulsing = true
                }
            }
    }
}

#Preview {
    LoadingPage()
}
