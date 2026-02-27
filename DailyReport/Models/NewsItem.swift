//
//  NewsItem.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct NewsItem: Identifiable {
    let id: UUID
    let category: String
    let headline: String
    let impact: Impact
    
    init(id: UUID = UUID(), category: String, headline: String, impact: Impact) {
        self.id = id
        self.category = category
        self.headline = headline
        self.impact = impact
    }
}
