//
//  FeedPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ReportPage: View {
    @State private var viewModel = FeedViewModel()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        content
            .task {
                await viewModel.loadFeed()
            }
            .onChange(of: scenePhase) { _, phase in
                // The app can sit in the background across the daily update,
                // so check for a newer report whenever it comes back.
                if phase == .active {
                    Task { await viewModel.loadFeed() }
                }
            }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingPage()

        case .failed(let message):
            ErrorPage(message: message) {
                Task { await viewModel.loadFeed() }
            }

        case .loaded(let feed):
            FeedView(feed: feed) {
                Task { await viewModel.loadFeed() }
            }
        }
    }
}

#Preview {
    ReportPage()
}
