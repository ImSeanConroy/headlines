//
//  HeadlinesWidget.swift
//  HeadlinesWidget
//
//  Created by Sean Conroy on 03/08/2026.
//

import WidgetKit
import SwiftUI

struct HeadlinesReportProvider: TimelineProvider {
    
    func placeholder(in context: Context) -> HeadlineEntry {
        HeadlineEntry.placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (HeadlineEntry) -> Void) {
        Task {
            completion(await makeEntry().entry)
        }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<HeadlineEntry>) -> Void) {
        Task {
            let (entry, isFresh) = await makeEntry()

            // Reload just after the daily report is published, or retry soon
            // if the network was unavailable.
            let nextReload = isFresh
                ? FeedService.nextUpdateDate()
                : Date.now.addingTimeInterval(30 * 60)

            completion(Timeline(entries: [entry], policy: .after(nextReload)))
        }
    }

    private func makeEntry() async -> (entry: HeadlineEntry, isFresh: Bool) {
        let service = FeedService()

        if let feed = try? await service.fetchFeed() {
            return (HeadlineEntry(date: .now, feed: feed, errorMessage: ""), true)
        }

        // Offline: show the last report we have rather than an error.
        if let cached = service.cachedFeed() {
            return (HeadlineEntry(date: .now, feed: cached, errorMessage: ""), false)
        }

        return (
            HeadlineEntry(
                date: .now,
                feed: nil,
                errorMessage: "Something went wrong while fetching the latest reports."
            ),
            false
        )
    }
}

struct HeadlinesReportWidgetEntryView : View {
    
    @Environment(\.widgetFamily) private var family
    
    let entry: HeadlineEntry

    var body: some View {
        if let feed = entry.feed {
            switch family {
            case .systemLarge:
                LargeWidgetView(feed: feed)
            default:
                LargeWidgetView(feed: feed)
            }
        } else {
            ErrorWidgetView(message: entry.errorMessage ?? "Something went wrong while fetching the latest reports.")
        }
    }
}

struct HeadlinesReportWidget: Widget {
    
    let kind: String = "HeadlinesReportWidget"

    var body: some WidgetConfiguration {
        
        StaticConfiguration(
            kind: kind,
            provider: HeadlinesReportProvider()
        ) { entry in
        
            if #available(iOS 17.0, *) {
                HeadlinesReportWidgetEntryView(entry: entry)
                    .containerBackground(for: .widget) {
                        Color(uiColor: .black)
                    }
            } else {
                HeadlinesReportWidgetEntryView(entry: entry)
                    .background(Color(uiColor: .black))
            }
        }
        .configurationDisplayName("Reports")
        .description("A quick view of the latest reports and key developments.")
        .supportedFamilies([.systemLarge])
    }
}

#Preview("Large", as: .systemLarge) {
    HeadlinesReportWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Large - Error", as: .systemLarge) {
    HeadlinesReportWidget()
} timeline: {
    HeadlineEntry.errorPreview
}
