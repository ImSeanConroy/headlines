//
//  Report.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct Report: Codable, Identifiable, Equatable {
    let id: String
    let headline: String
    let description: String
    let impact: Impact
}

extension Report {
    static let sample = Report(
        id: "1",
        headline: "US-Iran talks begin after shelved strike plan",
        description: "US President Trump announced talks starting Monday after deferring a major military strike, signaling potential de-escalation.",
        impact: .high
    )
}

extension Report {
    static let samples = [
        Report(
            id: "1",
            headline: "US-Iran talks begin after shelved strike plan",
            description: "US President Trump announced talks starting Monday after deferring a major military strike, signaling potential de-escalation.",
            impact: .high
        ),
        Report(
            id: "2",
            headline: "Russia strikes Kyiv; Ukraine faces missile shortage",
            description: "Russian missile and drone attacks caused casualties in Kyiv, as Ukraine reported depleting its Patriot missile interceptors.",
            impact: .medium
        ),
        Report(
            id: "3",
            headline: "Aung San Suu Kyi meets Red Cross representative",
            description: "Myanmar's detained former leader Aung San Suu Kyi held a rare meeting with an International Red Cross official.",
            impact: .low
        ),
        Report(
            id: "4",
            headline: "US-Iran talks begin after shelved strike plan",
            description: "US President Trump announced talks starting Monday after deferring a major military strike, signaling potential de-escalation.",
            impact: .high
        ),
        Report(
            id: "5",
            headline: "Russia strikes Kyiv; Ukraine faces missile shortage",
            description: "Russian missile and drone attacks caused casualties in Kyiv, as Ukraine reported depleting its Patriot missile interceptors.",
            impact: .medium
        ),
        Report(
            id: "6",
            headline: "Aung San Suu Kyi meets Red Cross representative",
            description: "Myanmar's detained former leader Aung San Suu Kyi held a rare meeting with an International Red Cross official.",
            impact: .low
        )
    ]
}
