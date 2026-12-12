//
//  HeadlineEntry.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import WidgetKit
import SwiftUI

struct HeadlineEntry: TimelineEntry {

    let date: Date
    let feed: FeedResponse?
    let errorMessage: String?

    static let placeholder = HeadlineEntry(
        date: Date(),
        feed: .sample,
        errorMessage: nil
    )

    static var preview: HeadlineEntry {
        HeadlineEntry(
            date: Date(),
            feed: .sample,
            errorMessage: nil
        )
    }

    static var errorPreview: HeadlineEntry {
        HeadlineEntry(
            date: Date(),
            feed: nil,
            errorMessage: "Something went wrong while fetching the latest reports."
        )
    }
}
