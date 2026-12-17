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
    @State private var isShowingSettings = false

    var body: some View {
        Group {
            if sizeClass == .regular {
                HStack(alignment: .top, spacing: 40) {
                    VStack(alignment: .leading, spacing: 0) {
                        header
                        Spacer(minLength: 52)
                        OutlookHeaderView(outlook: feed.outlook)
                        Spacer(minLength: 32)
                    }
                    .padding(.vertical, 24)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)

                    ScrollView {
                        ReportsListView(reports: feed.reports)
                            .padding(.vertical, 24)
                    }
                    .scrollIndicators(.hidden)
                    .refreshable { onRefresh() }
                    .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 32)
                .iPadReadableContent(maxWidth: 1240)
            } else {
                ScrollView {
                    VStack(alignment: .leading) {
                        header
                        Spacer(minLength: 256)
                        OutlookHeaderView(outlook: feed.outlook)
                        Spacer(minLength: 48)
                        ReportsListView(reports: feed.reports)
                    }
                    .padding(16)
                }
                .scrollIndicators(.hidden)
                .refreshable { onRefresh() }
                .frame(maxWidth: .infinity)
            }
        }
        .background(Theme.background)
        .sheet(isPresented: $isShowingSettings) {
            SettingsView()
        }
    }

    /// Logo on the left, settings button on the right.
    private var header: some View {
        HStack {
            SiteHeader()
            Spacer(minLength: 12)
            Button {
                Haptics.light()
                isShowingSettings = true
            } label: {
                Image(systemName: "gearshape")
            }
            .buttonStyle(.outlineIcon)
            .accessibilityLabel("Settings")
        }
    }
}

#Preview {
    FeedView(feed: .sample, onRefresh: {})
}
