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
        HStack(alignment: .top, spacing: 12) {

            VStack(alignment: .leading, spacing: 8) {
                Text(report.headline)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.primary)

//                Text(report.description)
//                    .font(.subheadline)
//                    .foregroundStyle(.secondary)
            }

            Spacer()

            ImpactIcon(impact: report.impact)
                .padding(.top, 2)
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
