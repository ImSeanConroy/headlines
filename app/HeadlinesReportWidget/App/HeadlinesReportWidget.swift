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
