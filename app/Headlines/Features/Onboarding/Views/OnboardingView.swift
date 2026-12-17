//
//  OnboardingView.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//

import SwiftUI

struct OnboardingView: View {

    let onFinish: () -> Void

    @ScaledMetric(relativeTo: .largeTitle) private var titleSize: CGFloat = 32

    private let features: [Report] = [
        Report(
            id: "1",
            headline: "No celebrity gossip.",
            description: "Award shows, breakups, and red carpets won't show up here. If it didn't shape the world today, it's not news — it's noise.",
            impact: .high
        ),
        Report(
            id: "2",
            headline: "No political theatre.",
            description: "We report what happened, not who yelled loudest about it. No hot takes, no spin, no outrage bait.",
            impact: .medium
        ),
        Report(
            id: "3",
            headline: "Just the important stuff.",
            description: "A handful of stories that actually matter, distilled to what you need to know — so five minutes here replaces an hour of scrolling.",
            impact: .low
        )
    ]

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    SiteHeader()

                    Spacer(minLength: 32)

                    VStack(alignment: .leading, spacing: 28) {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Just the \(Text("facts").foregroundStyle(Theme.mutedForeground)), nothing else.")
                                .font(.system(size: titleSize))
                                .foregroundStyle(Theme.foreground)
                                .accessibilityAddTraits(.isHeader)

                            Text("AI-written summaries of what's actually happening in the world — no fluff, no filler, no doomscrolling required.")
                                .font(.subheadline)
                                .foregroundStyle(Theme.mutedForeground)
                                .lineSpacing(2)
                        }
                        .fixedSize(horizontal: false, vertical: true)

                        ReportsListView(reports: features, showsImpactLabels: false)

//                        A
                        
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 24)
                .frame(minHeight: proxy.size.height, alignment: .top)
                .iPadReadableContent(maxWidth: 560)
            }
            .scrollIndicators(.hidden)
            .scrollBounceBehavior(.basedOnSize)
        }
        .background(Theme.background)
    }
}

#Preview {
    OnboardingView(onFinish: {})
}
