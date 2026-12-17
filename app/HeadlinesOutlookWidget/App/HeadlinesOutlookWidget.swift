//
//  HeadlinesWidget.swift
//  HeadlinesWidget
//
//  Created by Sean Conroy on 03/08/2026.
//

import WidgetKit
import SwiftUI

struct HeadlinesOutlookProvider: TimelineProvider {
    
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

struct HeadlinesOutlookWidgetEntryView : View {
    
    @Environment(\.widgetFamily) private var family
    
    let entry: HeadlineEntry

    var body: some View {
        if let feed = entry.feed {
            switch family {
            case .systemSmall:
                SmallOutlookWidgetView(feed: feed)
            case .systemMedium:
                MediumOutlookWidgetView(feed: feed)
            default:
                MediumOutlookWidgetView(feed: feed)
            }
        } else {
            ErrorWidgetView(message: entry.errorMessage ?? "Something went wrong while fetching the latest reports.")
        }
    }
}

struct HeadlinesOutlookWidget: Widget {
    
    let kind: String = "HeadlinesOutlookWidget"

    var body: some WidgetConfiguration {
        
        StaticConfiguration(
            kind: kind,
            provider: HeadlinesOutlookProvider()
        ) { entry in
        
            if #available(iOS 17.0, *) {
                HeadlinesOutlookWidgetEntryView(entry: entry)
                    .containerBackground(for: .widget) {
                        Color(uiColor: .black)
                    }
            } else {
                HeadlinesOutlookWidgetEntryView(entry: entry)
                    .background(Color(uiColor: .black))
            }
        }
        .configurationDisplayName("Outlook")
        .description("A quick summary of the latest outlook and what to expect.")
        .supportedFamilies([
            .systemSmall,
            .systemMedium,
        ])
    }
}

#Preview("Small", as: .systemSmall) {
    HeadlinesOutlookWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Medium", as: .systemMedium) {
    HeadlinesOutlookWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Small - Error", as: .systemSmall) {
    HeadlinesOutlookWidget()
} timeline: {
    HeadlineEntry.errorPreview
}

#Preview("Medium - Error", as: .systemMedium) {
    HeadlinesOutlookWidget()
} timeline: {
    HeadlineEntry.errorPreview
}
