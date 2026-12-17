//
//  FeedViewModel.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI
import WidgetKit

@MainActor
@Observable
final class FeedViewModel {

    private let service = FeedService()
    private var isFetching = false

    var state: FeedState = .idle

    /// Loads the latest feed. Safe to call on launch, on returning to the
    /// foreground and from pull-to-refresh: if a feed is already showing it
    /// stays on screen while the new one loads, instead of flashing the skeleton.
    func loadFeed() async {
        guard !isFetching else { return }
        isFetching = true
        defer { isFetching = false }

        let previousFeed = currentFeed
        if previousFeed == nil {
            state = .loading
        }

        do {
            let feed = try await service.fetchFeed()
            state = .loaded(feed)

            // Let the widgets pick up a new report straight away.
            if feed != previousFeed {
                WidgetCenter.shared.reloadAllTimelines()
            }
        } catch {
            if let fallback = previousFeed ?? service.cachedFeed() {
                // Offline: keep showing the last report we have.
                state = .loaded(fallback)
            } else {
                state = .failed(error.localizedDescription)
            }
        }
    }

    private var currentFeed: FeedResponse? {
        if case .loaded(let feed) = state { return feed }
        return nil
    }
}
