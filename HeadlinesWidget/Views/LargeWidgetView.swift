//
//  LargeWidgetView.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import SwiftUI

struct LargeWidgetView: View {
    let feed: FeedResponse

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            VStack(spacing: 10) {
                ForEach(feed.reports.prefix(5)) { report in
                    
                    HStack(alignment: .center, spacing: 12) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(report.headline)
                                .font(.footnote.weight(.medium))
                                .foregroundStyle(.white)
                                .lineLimit(2)
//                                .truncationMode(.tail)
//                                .multilineTextAlignment(.leading)
//                                .fixedSize(horizontal: false, vertical: true)
//                                .layoutPriority(1)
                        }
//                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Spacer()
                        
                        ImpactIcon(impact: report.impact, size: 28)
                    }
                    .padding(12)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color(.gray).opacity(0.5), lineWidth: 0.5)
                    )
                    .shadow(color: .black.opacity(0.1), radius: 12, y: 4)
                }
            }
        }
    }
}


