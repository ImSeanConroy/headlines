//
//  ReportViews.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ReportsListView: View {

    let reports: [Report]
    var showsImpactLabels = true

    var body: some View {
        VStack(spacing: 12) {
            ForEach(reports) { report in
                ReportCardView(report: report, showsImpactLabel: showsImpactLabels)
            }
        }
    }
}

/// A single report, matching the web's `ReportCard`.
struct ReportCardView: View {

    let report: Report
    var showsImpactLabel = true

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 12) {
                Text(report.headline)
                    .font(.callout.weight(.medium))
                    .foregroundStyle(Theme.foreground)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)

                ImpactBadge(impact: report.impact, showsLabel: showsImpactLabel)
            }

            Text(report.description)
                .font(.subheadline)
                .foregroundStyle(Theme.mutedForeground)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .cardStyle()
        .accessibilityElement(children: .combine)
    }
}

#Preview("Report List") {
    ReportsListView(reports: Report.samples)
        .padding()
}

#Preview("Report Card") {
    ReportCardView(report: .sample)
        .padding()
}
