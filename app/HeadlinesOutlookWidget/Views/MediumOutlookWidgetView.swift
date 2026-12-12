//
//  MediumWidgetView.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import SwiftUI

struct MediumOutlookWidgetView: View {
    
    let feed: FeedResponse
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Today's outlook is \(Text(feed.outlook.headlineLines[0].lowercased()).foregroundStyle(.gray)) \(Text(feed.outlook.headlineLines[1])) yesterday")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
                .allowsTightening(true)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 10) {
                ForEach(feed.reports) { report in
                    ImpactIcon(impact: report.impact, size: 36)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
