//
//  FeedViewModel.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

@Observable
class FeedViewModel {
    private(set) var feed: FeedResponse? = nil
    private(set) var isLoading = false
    private(set) var errorMessage: String? = nil

    private let service = FeedService()

    @MainActor
    func loadFeed() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            feed = try await service.fetchFeed()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
