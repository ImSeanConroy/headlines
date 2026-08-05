//
//  FeedService.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import Foundation

struct FeedService {
    private let url = URL(
        string: Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as! String
    )!
    
    func fetchFeed() async throws -> FeedResponse {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(FeedResponse.self, from: data)
    }
}
