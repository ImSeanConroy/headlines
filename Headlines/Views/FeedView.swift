//
//  FeedView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct FeedView: View {
    @State private var viewModel = FeedViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                LoadingView()
                
            } else if let error = viewModel.errorMessage {
                ErrorView(message: error) {
                    Task { await viewModel.loadFeed() }
                }
                
            } else if let feed = viewModel.feed {
                FeedContentView(feed: feed) {
                    Task { await viewModel.loadFeed() }
                }
            }
        }
        .onAppear {
            Task {
                await viewModel.loadFeed()
            }
        }
    }
}

// MARK: - Main content

private struct FeedContentView: View {
    let feed: FeedResponse
    let onRefresh: () -> Void

    // Detect iPad / large screen for side-by-side layout
    @Environment(\.horizontalSizeClass) private var sizeClass

    var body: some View {
        if sizeClass == .regular {
            // iPad — side by side (matches lg:grid-cols-5)
            HStack(alignment: .top, spacing: 32) {
                OutlookHeaderView(outlook: feed.outlook)
                    .frame(maxWidth: .infinity)

                ReportsListView(reports: feed.reports, onRefresh: onRefresh)
                    .frame(maxWidth: .infinity)
            }
            .padding(32)
        } else {
            // iPhone — stacked vertically
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    OutlookHeaderView(outlook: feed.outlook)
                    ReportsListView(reports: feed.reports, onRefresh: onRefresh)
                }
                .padding(20)
            }
            .refreshable { onRefresh() }
        }
    }
}

// MARK: - Reports list

private struct ReportsListView: View {
    let reports: [Report]
    let onRefresh: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            ForEach(reports) { report in
                ReportCardView(report: report)
            }
        }
        .padding(16)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color(.gray).opacity(0.5), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.10), radius: 12, y: 4)
    }
}

#Preview {
    FeedView()
}
