//
//  ReportPageOne.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ReportPageOne: View {
    
    let reports: [Report]
    let onRefresh: () -> Void
    let onBack: () -> Void
    let onNext: () -> Void

    var body: some View {
        ActionScrollView(onRefresh: onRefresh) {
            VStack(alignment: .leading, spacing: 20) {
                ReportsListView(reports: reports, onRefresh: onRefresh)
                SplitActionRow(leadingRatio: 0.4) {
                    ActionButton(title: "Back", leadingIcon: "chevron.left", action: onBack)
                } trailing: {
                    ActionButton(title: "Next", trailingIcon: "chevron.right", action: onNext)
                }
            }
            .padding(.bottom, 12)
        }
    }
}

#Preview {
    ReportPageOne(
        reports: Array(Report.samples.prefix(3)),
        onRefresh: {},
        onBack: {},
        onNext: {}
    )
}
