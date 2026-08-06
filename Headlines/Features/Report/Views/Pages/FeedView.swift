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
        content.task {
            await viewModel.loadFeed()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingView()

        case .failed(let message):
            ErrorView(message: message) {
                Task { await viewModel.loadFeed() }
            }

        case .loaded(let feed):
            FeedContentView(feed: feed, nextRefreshDate: viewModel.nextRefreshDate) {
                Task { await viewModel.loadFeed() }
            }
        }
    }
}

// MARK: - Main content

private struct FeedContentView: View {
    let feed: FeedResponse
    let nextRefreshDate: Date
    let onRefresh: () -> Void

    // Detect iPad / large screen for side-by-side layout
    @Environment(\.horizontalSizeClass) private var sizeClass

    var body: some View {
        Group {
            if sizeClass == .regular {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Spacer()
                        RefreshCountdownBadge(nextRefreshDate: nextRefreshDate)
                    }

                    HStack(alignment: .top, spacing: 32) {
                        OutlookHeaderView(outlook: feed.outlook)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        ReportsListView(reports: feed.reports, onRefresh: onRefresh)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
                .iPadReadableContent(maxWidth: 1120)
            } else {
                FeedPagerView(feed: feed, nextRefreshDate: nextRefreshDate, onRefresh: onRefresh)
            }
        }
    }
}

// MARK: - Swipeable pager (iPhone / compact)

private struct FeedPagerView: View {
    let feed: FeedResponse
    let nextRefreshDate: Date
    let onRefresh: () -> Void

    @State private var currentPage = 0
    @State private var isShowingSettings = false

    private var firstThree: [Report] {
        Array(feed.reports.prefix(3))
    }

    private var remaining: [Report] {
        Array(feed.reports.dropFirst(3))
    }

    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .center) {
                PageIndicator(current: currentPage, total: 3)
                Spacer()
                RefreshCountdownBadge(nextRefreshDate: nextRefreshDate)
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)

            TabView(selection: $currentPage) {
                pageScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        OutlookHeaderView(outlook: feed.outlook)

                        pagerActionButton(title: "Next", trailingIcon: "chevron.right") {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                currentPage = 1
                            }
                        }
                    }
                    .padding(.bottom, 12)
                }
                .tag(0)

                pageScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        ReportsListView(reports: firstThree, onRefresh: onRefresh)

                        splitActionRow(leadingRatio: 0.4) {
                            pagerActionButton(title: "Back", leadingIcon: "chevron.left") {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    currentPage = 0
                                }
                            }
                        } trailing: {
                            pagerActionButton(title: "Next", trailingIcon: "chevron.right") {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    currentPage = 2
                                }
                            }
                        }
                    }
                    .padding(.bottom, 12)
                }
                .tag(1)

                pageScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        ReportsListView(reports: remaining, onRefresh: onRefresh)

                        splitActionRow(leadingRatio: 0.6) {
                            pagerActionButton(title: "Back", leadingIcon: "chevron.left") {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    currentPage = 1
                                }
                            }
                        } trailing: {
                            pagerActionButton(title: "Settings", trailingIcon: "chevron.right") {
                                isShowingSettings = true
                            }
                        }
                    }
                    .padding(.bottom, 12)
                }
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut(duration: 0.2), value: currentPage)
        }
        .sheet(isPresented: $isShowingSettings) {
            SettingsView()
        }
    }

    @ViewBuilder
    private func pageScrollView<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        GeometryReader { proxy in
            ScrollView {
                content()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(minHeight: proxy.size.height, alignment: .bottom)
                    .padding(.horizontal, 20)
                    .iPadReadableContent(maxWidth: 1120)
            }
            .refreshable { onRefresh() }
        }
    }

    private func pagerActionButton(
        title: String,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let leadingIcon {
                    Image(systemName: leadingIcon)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                
                Text(title)
                    .font(.subheadline)
                
                if let trailingIcon {
                    Spacer()
                    Image(systemName: trailingIcon)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(.background)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(.gray).opacity(0.35), lineWidth: 0.5)
            )
        }
        .buttonStyle(.plain)
    }

    private func splitActionRow<Leading: View, Trailing: View>(
        leadingRatio: CGFloat,
        @ViewBuilder leading: @escaping () -> Leading,
        @ViewBuilder trailing: @escaping () -> Trailing
    ) -> some View {
        GeometryReader { proxy in
            let spacing: CGFloat = 10
            let availableWidth = max(proxy.size.width - spacing, 0)
            let clampedRatio = min(max(leadingRatio, 0), 1)
            let leadingWidth = availableWidth * clampedRatio
            let trailingWidth = availableWidth - leadingWidth

            HStack(spacing: spacing) {
                leading()
                    .frame(width: leadingWidth)

                trailing()
                    .frame(width: trailingWidth)
            }
        }
        .frame(height: 48)
    }
}

private struct RefreshCountdownBadge: View {
    let nextRefreshDate: Date

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = remainingInterval(at: context.date)

            HStack(spacing: 6) {
                Image(systemName: "clock")
                Text(format(remaining))
                    .monospacedDigit()
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(.background)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.gray).opacity(0.35), lineWidth: 0.5)
            )
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Next refresh in \(accessibilityText(for: remaining))")
        }
    }

    private func remainingInterval(at now: Date) -> TimeInterval {
        let target = nextRefreshDate > now ? nextRefreshDate : FeedService.nextRefreshDate(from: now)
        return max(0, target.timeIntervalSince(now))
    }

    private func format(_ interval: TimeInterval) -> String {
        let totalSeconds = max(Int(interval), 0)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }

    private func accessibilityText(for interval: TimeInterval) -> String {
        let totalSeconds = max(Int(interval), 0)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return "\(hours) hours, \(minutes) minutes, \(seconds) seconds"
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
