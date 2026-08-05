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

    func loadFeed() async {
        state = .loading
        do {
            let result = try await service.fetchFeed()
            state = .loaded(result)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
