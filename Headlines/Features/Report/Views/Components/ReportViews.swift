//
//  ReportViews.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ReportsListView: View {
    
    let reports: [Report]
    let onRefresh: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            ForEach(reports) { report in
                ReportCardView(report: report)
            }
        }
        .outCard()
    }
}

struct ReportCardView: View {
    
    let report: Report

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 8) {
                Text(report.headline)
                    .font(.headline.weight(.medium))
                    .foregroundStyle(.primary)
                
                Spacer()
                
                ImpactIcon(impact: report.impact, size: 32)
                    .padding(.top, 2)
            }
            
            Text(report.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .innerCard()
    }
}

#Preview("Report List") {
    ReportsListView(reports: Report.samples, onRefresh: {})
}

#Preview("Report Card") {
    ReportCardView(report: .sample)
}

