//
//  NewsCardView.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct NewsCardView: View {
    
    let item: NewsItem
    
    var body: some View {
        VStack(spacing: 8) {
            
            HStack {
                Text(item.category.uppercased())
                    .foregroundStyle(.gray.opacity(0.7))
                    .font(.caption2.weight(.semibold))
                    .tracking(0.8)
                
                Spacer()
                
                Label(item.impact.rawValue, systemImage: item.impact.icon)
                    .font(.caption2)
                    .foregroundStyle(item.impact.color)
            }
            HStack(alignment: .top) {
                Text(item.headline)
                    .font(.system(size: 17, weight: .semibold))
                    .lineLimit(2)
                
                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.systemGray6))
        )
    }
}

#Preview {
    NewsCardView(item: NewsItem(
        category: "Climate",
        headline: "Severe flooding displaces thousands",
        impact: .medium)
    )
    .padding()
}
