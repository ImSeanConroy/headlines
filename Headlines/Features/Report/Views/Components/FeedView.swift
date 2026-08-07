//
//  FeedView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct FeedView: View {
    
    let feed: FeedResponse
    let onRefresh: () -> Void

    @Environment(\.horizontalSizeClass) private var sizeClass

    var body: some View {
        Group {
            if sizeClass == .regular {
                // iPad Layout
                HStack(alignment: .top, spacing: 32) {
                    VStack(alignment: .leading, spacing: 24) {
                        OutlookHeaderView(outlook: feed.outlook)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        RefreshCountdownBadge()
                    }

                    ReportsListView(reports: feed.reports, onRefresh: onRefresh)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
                .iPadReadableContent(maxWidth: 1120)
            } else {
                // iPhone Layout
                SwipeView(feed: feed, onRefresh: onRefresh)
            }
        }
    }
}

#Preview {
    FeedView(feed: .sample, onRefresh: {})
}
