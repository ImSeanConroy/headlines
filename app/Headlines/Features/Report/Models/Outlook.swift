//
//  Outlook.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct Outlook: Codable, Equatable {
    let headlineLines: [String]
    let date: String
    let description: String
}

extension Outlook {
    static let sample = Outlook(
        headlineLines: ["worse", "than"],
        date: "Friday 10th April, 2026",
        description: "Markets remain steady while geopolitical tensions and macroeconomic signals continue to shape investor sentiment."
    )
}
