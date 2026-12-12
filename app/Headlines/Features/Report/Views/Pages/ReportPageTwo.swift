//
//  ReportPageTwo.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ReportPageTwo: View {
    
    let reports: [Report]
    let onRefresh: () -> Void
    let onBack: () -> Void
    let onSettings: () -> Void

    var body: some View {
        ActionScrollView(onRefresh: onRefresh) {
            VStack(alignment: .leading, spacing: 20) {
                ReportsListView(reports: reports, onRefresh: onRefresh)
                SplitActionRow(leadingRatio: 0.6) {
                    ActionButton(title: "Back", leadingIcon: "chevron.left", action: onBack)
                } trailing: {
                    ActionButton(title: "Settings", trailingIcon: "chevron.right", action: onSettings)
                }
            }
            .padding(.bottom, 12)
        }
    }
}

#Preview {
    ReportPageTwo(
        reports: Array(Report.samples.prefix(3)),
        onRefresh: {},
        onBack: {},
        onSettings: {}
    )
}
