//
//  HeadlineEntry.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import WidgetKit
import SwiftUI

struct HeadlineEntry: TimelineEntry {
    let date: Date
    let feed: FeedResponse?
    let errorMessage: String?

    private static var sampleFeed: FeedResponse {
        FeedResponse(
            outlook: Outlook(
                headlineLines: ["Heightened", "relative to"],
                date: "Monday 3rd August, 2026",
                description: "Global events present a mixed landscape, with diplomatic progress balanced by ongoing conflicts and urgent environmental warnings."
            ),
            reports: [
                Report(id: "1", headline: "US-Iran talks begin after shelved strike plan", description: "US President Trump announced talks starting Monday after deferring a major military strike, signaling potential de-escalation.", impact: .high),
                Report(id: "2", headline: "Russia strikes Kyiv; Ukraine faces missile shortage", description: "Russian missile and drone attacks caused casualties in Kyiv, as Ukraine reported depleting its Patriot missile interceptors.", impact: .medium),
                Report(id: "3", headline: "Aung San Suu Kyi meets Red Cross representative", description: "Myanmar's detained former leader Aung San Suu Kyi held a rare meeting with an International Red Cross official.", impact: .low),
                Report(id: "4", headline: "Global warming rate sharply accelerating, scientists confirm", description: "Researchers confirm the planet is warming significantly faster, with a notable acceleration observed over the last decade.", impact: .medium),
                Report(id: "5", headline: "Fatal helicopter crash fighting Greek wildfires", description: "Two crew members died when firefighting helicopters collided while battling a major wildfire raging west of Athens, Greece.", impact: .low),
                Report(id: "6", headline: "AI reveals global ocean algae boom spreading", description: "AI analysis of satellite data shows massive floating algae blooms are rapidly expanding across the world's oceans.", impact: .high)
            ]
        )
    }

    static let placeholder = HeadlineEntry(
        date: Date(),
        feed: sampleFeed,
        errorMessage: nil
    )

    static var preview: HeadlineEntry {
        HeadlineEntry(date: Date(), feed: sampleFeed, errorMessage: nil)
    }

    static var errorPreview: HeadlineEntry {
        HeadlineEntry(
            date: Date(),
            feed: nil,
            errorMessage: "Something went wrong while fetching the latest reports."
        )
    }
}
