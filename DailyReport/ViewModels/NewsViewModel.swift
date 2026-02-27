//
//  NewsViewModel.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import Foundation
import Combine

@MainActor
final class NewsViewModel: ObservableObject {
    
    @Published var news: [NewsItem] = []
    @Published var isLoading = false
    
    private let service = NewsService()
    
    func loadNews() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            news = try await service.fetchNews()
        } catch {
            print("Failed to fetch news:", error)
        }
    }
}
