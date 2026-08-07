//
//  OnboardingView.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//

import SwiftUI

struct OnboardingView: View {

    let onFinish: () -> Void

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
        VStack(alignment: .leading, spacing: 20) {
                    
            Spacer()
                    
            VStack(alignment: .leading, spacing: 8) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Headlines".uppercased())
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(.secondary)
                        .kerning(0.8)
                   
                    Text("Just the Facts.")
                        .font(.system(size: 36, weight: .bold))
                }
                
                Text("AI-written summaries of what's actually happening in the world — no fluff, no filler, no doomscrolling required.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(3)
            }
                    
            ReportsListView(reports: features, onRefresh: {})
                
            ActionButton(title: "Next", trailingIcon: "chevron.right", action: {
                Haptics.success()
                onFinish()
            })
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 24)
        .background(Color("Background"))
    }
}

#Preview {
    OnboardingView(onFinish: {})
}
