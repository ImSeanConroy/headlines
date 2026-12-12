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

    private let cacheKey = "reportCacheEntry"

    private struct FeedCacheEntry: Codable {
        let feed: FeedResponse
        let fetchedAt: Date
    }

    static func nextRefreshDate(from referenceDate: Date) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let refresh = calendar.date(bySettingHour: 7, minute: 0, second: 0, of: referenceDate)!
        return referenceDate < refresh ? refresh : calendar.date(byAdding: .day, value: 1, to: refresh)!
    }

    func currentNextRefreshDate() -> Date {
        Self.nextRefreshDate(from: loadCachedFeed()?.fetchedAt ?? Date())
    }

    func fetchFeed() async throws -> FeedResponse {
        let now = Date()
        let cached = loadCachedFeed()

        if let cached, now < Self.nextRefreshDate(from: cached.fetchedAt) {
            return cached.feed
        }

        do {
            let freshFeed = try await fetchFromNetwork()
            saveCachedFeed(freshFeed, fetchedAt: now)
            return freshFeed
        } catch {
            // Fall back to stale cache when network fails.
            if let cached {
                return cached.feed
            }
            throw error
        }
    }

    private func fetchFromNetwork() async throws -> FeedResponse {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(FeedResponse.self, from: data)
    }

    private func loadCachedFeed() -> FeedCacheEntry? {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else { return nil }
        return try? JSONDecoder().decode(FeedCacheEntry.self, from: data)
    }

    private func saveCachedFeed(_ feed: FeedResponse, fetchedAt: Date) {
        guard let data = try? JSONEncoder().encode(FeedCacheEntry(feed: feed, fetchedAt: fetchedAt)) else { return }
        UserDefaults.standard.set(data, forKey: cacheKey)
    }
}
