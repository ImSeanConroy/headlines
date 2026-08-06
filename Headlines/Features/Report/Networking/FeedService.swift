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

    private let cacheKey = "feedCacheEntry"

    private struct FeedCacheEntry: Codable {
        let feed: FeedResponse
        let fetchedAt: Date
    }
    
    static func nextRefreshDate(from referenceDate: Date) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let todayRefresh = calendar.date(
            bySettingHour: 7,
            minute: 0,
            second: 0,
            of: referenceDate
        )!

        if referenceDate < todayRefresh {
            return todayRefresh
        }

        return calendar.date(byAdding: .day, value: 1, to: todayRefresh)!
    }

    func currentNextRefreshDate() -> Date {
        if let cached = loadCachedFeed() {
            return Self.nextRefreshDate(from: cached.fetchedAt)
        }

        return Self.nextRefreshDate(from: Date())
    }

    func fetchFeed() async throws -> FeedResponse {
        let now = Date()

        if let cached = loadCachedFeed(), shouldUseCachedFeed(cached, at: now) {
            return cached.feed
        }

        do {
            let freshFeed = try await fetchFromNetwork()
            saveCachedFeed(freshFeed, fetchedAt: now)
            return freshFeed
        } catch {
            // Fall back to stale cache when network fails.
            if let cached = loadCachedFeed() {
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

    private func shouldUseCachedFeed(_ cached: FeedCacheEntry, at now: Date) -> Bool {
        now < Self.nextRefreshDate(from: cached.fetchedAt)
    }

    private func loadCachedFeed() -> FeedCacheEntry? {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else {
            return nil
        }

        return try? JSONDecoder().decode(FeedCacheEntry.self, from: data)
    }

    private func saveCachedFeed(_ feed: FeedResponse, fetchedAt: Date) {
        let entry = FeedCacheEntry(feed: feed, fetchedAt: fetchedAt)
        guard let data = try? JSONEncoder().encode(entry) else {
            return
        }

        UserDefaults.standard.set(data, forKey: cacheKey)
    }
}
