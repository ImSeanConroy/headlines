//
//  HeadlinesWidget.swift
//  HeadlinesWidget
//
//  Created by Sean Conroy on 03/08/2026.
//

import WidgetKit
import SwiftUI

struct HeadlinesProvider: TimelineProvider {
    
    func placeholder(in context: Context) -> HeadlineEntry {
        HeadlineEntry.placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (HeadlineEntry) -> Void) {
        Task {
            completion(await makeEntry())
        }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<HeadlineEntry>) -> Void) {
        Task {
            let calendar = Calendar.current
            let now = Date()
            let nextDay = calendar.date(
                byAdding: .day,
                value: 1,
                to: calendar.startOfDay(for: now)
            )!
            
            let entry = await makeEntry()
            let timeline = Timeline(entries: [entry], policy: .after(nextDay))
            
            completion(timeline)
        }
    }

    private func makeEntry() async -> HeadlineEntry {
        do {
            let feed = try await FeedService().fetchFeed()
            return HeadlineEntry(date: Date(), feed: feed, errorMessage: "")
        } catch {
            return HeadlineEntry(
                date: Date(),
                feed: nil,
                errorMessage: "Something went wrong while fetching the latest reports."
            )
        }
    }
}

struct HeadlinesWidgetEntryView : View {
    
    @Environment(\.widgetFamily) private var family
    
    let entry: HeadlineEntry

    var body: some View {
        if let feed = entry.feed {
            switch family {
            case .systemSmall:
                SmallWidgetView(feed: feed)
            case .systemMedium:
                MediumWidgetView(feed: feed)
            case .systemLarge:
                LargeWidgetView(feed: feed)
            default:
                MediumWidgetView(feed: feed)
            }
        } else {
            ErrorWidgetView(message: entry.errorMessage ?? "Something went wrong while fetching the latest reports.")
        }
    }
}

struct HeadlinesWidget: Widget {
    
    let kind: String = "HeadlinesWidget"

    var body: some WidgetConfiguration {
        
        StaticConfiguration(
            kind: kind,
            provider: HeadlinesProvider()
        ) { entry in
        
            if #available(iOS 17.0, *) {
                HeadlinesWidgetEntryView(entry: entry)
                    .containerBackground(for: .widget) {
                        Color(uiColor: .black)
                    }
            } else {
                HeadlinesWidgetEntryView(entry: entry)
                    .background(Color(uiColor: .black))
            }
        }
        .configurationDisplayName("Headlines Widget")
        .description("Latest market outlook and top reports.")
        .supportedFamilies([
            .systemSmall,
            .systemMedium,
            .systemLarge
        ])
    }
}

#Preview("Small", as: .systemSmall) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Medium", as: .systemMedium) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Large", as: .systemLarge) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.preview
}

#Preview("Small - Error", as: .systemSmall) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.errorPreview
}

#Preview("Medium - Error", as: .systemMedium) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.errorPreview
}

#Preview("Large - Error", as: .systemLarge) {
    HeadlinesWidget()
} timeline: {
    HeadlineEntry.errorPreview
}
