//
//  FeedService.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//
//  Shared with both widget extensions.
//
//  Caching is deliberately simple: always ask the network for the latest
//  feed, and keep the last good response only as an offline fallback. The
//  payload is small and the API sends `Cache-Control: no-store`, so there's
//  no need to guess when the server-side report changes.
//

import Foundation

struct FeedService {

    private let url = URL(
        string: Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as! String
    )!

    private let cacheKey = "cachedFeed"

    /// Fetches the latest feed from the API and saves it as the offline fallback.
    func fetchFeed() async throws -> FeedResponse {
        var request = URLRequest(url: url, timeoutInterval: 15)
        request.cachePolicy = .reloadIgnoringLocalCacheData

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let feed = try JSONDecoder().decode(FeedResponse.self, from: data)
        UserDefaults.standard.set(data, forKey: cacheKey)
        return feed
    }

    /// The last feed fetched successfully, for use when the network is unavailable.
    func cachedFeed() -> FeedResponse? {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else { return nil }
        return try? JSONDecoder().decode(FeedResponse.self, from: data)
    }

    /// When a new report should be available: shortly after the daily
    /// 07:00 UTC update (see `infrastructure/main.tf`), leaving time for generation.
    static func nextUpdateDate(after date: Date = .now) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!

        let todaysUpdate = calendar.date(bySettingHour: 7, minute: 10, second: 0, of: date)!
        return date < todaysUpdate
            ? todaysUpdate
            : calendar.date(byAdding: .day, value: 1, to: todaysUpdate)!
    }
}
