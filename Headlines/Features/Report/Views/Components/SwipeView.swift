//
//  SwipeView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct SwipeView: View {
    
    let feed: FeedResponse
    let onRefresh: () -> Void

    @State private var currentPage = 0
    @State private var isShowingSettings = false

    private var firstThree: [Report] { Array(feed.reports.prefix(3)) }
    private var remaining: [Report] { Array(feed.reports.dropFirst(3)) }

    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .center) {
                PageIndicator(current: currentPage, total: 3)
                Spacer()
                RefreshCountdownBadge()
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)

            TabView(selection: $currentPage) {
                OutlookPage(outlook: feed.outlook, onRefresh: onRefresh) {
                    withAnimation(.easeInOut(duration: 0.2)) { currentPage = 1 }
                }
                .tag(0)

                ReportPageOne(reports: firstThree, onRefresh: onRefresh) {
                    withAnimation(.easeInOut(duration: 0.2)) { currentPage = 0 }
                } onNext: {
                    withAnimation(.easeInOut(duration: 0.2)) { currentPage = 2 }
                }
                .tag(1)

                ReportPageTwo(reports: remaining, onRefresh: onRefresh) {
                    withAnimation(.easeInOut(duration: 0.2)) { currentPage = 1 }
                } onSettings: {
                    Haptics.light()
                    isShowingSettings = true
                }
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut(duration: 0.2), value: currentPage)
            .onChange(of: currentPage) {
                Haptics.light()
            }
        }
        .sheet(isPresented: $isShowingSettings) {
            SettingsView()
        }
    }
}

#Preview {
    SwipeView(feed: .sample, onRefresh: {})
}
