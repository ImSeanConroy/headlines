//
//  SmallWidgetView.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import SwiftUI

struct SmallOutlookWidgetView: View {
    
    let feed: FeedResponse
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Spacer()
            
            Text("Today's outlook is \(Text(feed.outlook.headlineLines[0].lowercased()).foregroundStyle(.gray)) \(Text(feed.outlook.headlineLines[1])) yesterday")
            .font(.headline.weight(.semibold))
            .foregroundStyle(.white)
            .multilineTextAlignment(.leading)
            .allowsTightening(true)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
