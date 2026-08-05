//
//  ReportCardView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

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
        .padding(12)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.gray).opacity(0.5), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.1), radius: 12, y: 4)
    }
}

