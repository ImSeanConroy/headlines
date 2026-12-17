//
//  FeedResponse.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct FeedResponse: Codable, Equatable {
    let outlook: Outlook
    let reports: [Report]
}

extension FeedResponse {
    static let sample = FeedResponse(
        outlook: .sample,
        reports: Report.samples
    )
}
