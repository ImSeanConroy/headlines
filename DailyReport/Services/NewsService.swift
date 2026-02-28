//
//  NewsService.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import Foundation

struct NewsService {
    
    func fetchNews() async throws -> [NewsItem] {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        return [
            NewsItem(category: "Markets",
                     headline: "Federal Reserve signals rate pause",
                     impact: .high),
            
            NewsItem(category: "Geopolitics",
                     headline: "Ceasefire talks resume in Europe",
                     impact: .high),
            
            NewsItem(category: "Technology",
                     headline: "Major AI model unveiled",
                     impact: .medium),
            
            NewsItem(category: "Climate",
                     headline: "Severe flooding displaces thousands",
                     impact: .medium),
            
            NewsItem(category: "Markets",
                     headline: "Federal Reserve signals rate pause",
                    impact: .high),
            
            NewsItem(category: "Climate",
                    headline: "Severe flooding displaces thousands",
                    impact: .medium),
        ]
    }
}
