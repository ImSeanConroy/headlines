//
//  Models.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct FeedResponse: Decodable {
    let outlook: Outlook
    let reports: [Report]
}

struct Outlook: Decodable {
    let headlineLines: [String]
    let date: String
    let description: String
}

struct Report: Decodable, Identifiable {
    let id: String
    let headline: String
    let description: String
    let impact: Impact
}

enum Impact: String, Decodable {
    case high, medium, low

    var color: Color {
        switch self {
        case .high:   .red
        case .medium: .orange
        case .low:    .green
        }
    }

    var label: String {
        rawValue.uppercased()
    }
}

enum FeedState {
    case idle
    case loading
    case loaded(FeedResponse)
    case failed(String)
}
