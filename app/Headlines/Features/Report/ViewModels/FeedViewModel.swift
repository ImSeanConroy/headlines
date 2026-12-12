//
//  FeedViewModel.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

@MainActor
@Observable
final class FeedViewModel {

    private let service = FeedService()

    var state: FeedState = .idle
    var nextRefreshDate: Date = FeedService.nextRefreshDate(from: Date())

    func loadFeed() async {
        state = .loading
        nextRefreshDate = service.currentNextRefreshDate()

        do {
            let result = try await service.fetchFeed()
            state = .loaded(result)
            nextRefreshDate = service.currentNextRefreshDate()
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
