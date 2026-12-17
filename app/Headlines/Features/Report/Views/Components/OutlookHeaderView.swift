//
//  OutlookHeaderView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

/// "Today's outlook is *worse* than yesterday", followed by the summary and date.
struct OutlookHeaderView: View {

    let outlook: Outlook

    @Environment(\.horizontalSizeClass) private var sizeClass
    @ScaledMetric(relativeTo: .largeTitle) private var compactTitleSize: CGFloat = 32
    @ScaledMetric(relativeTo: .largeTitle) private var regularTitleSize: CGFloat = 44

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Today’s outlook is \(Text(outlook.comparison).foregroundStyle(Theme.mutedForeground)) \(outlook.connector) yesterday")
                .font(.system(size: sizeClass == .regular ? regularTitleSize : compactTitleSize))
                .foregroundStyle(Theme.foreground)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)

            VStack(alignment: .leading, spacing: 12) {
                Text(outlook.description)
                    .fixedSize(horizontal: false, vertical: true)
                Text(outlook.date)
            }
            .font(.subheadline)
            .foregroundStyle(Theme.mutedForeground)
            .lineSpacing(2)
        }
        .frame(maxWidth: 560, alignment: .leading)
    }
}

extension Outlook {
    /// The comparison word, e.g. "worse". Empty if the payload is incomplete.
    var comparison: String { headlineLines.first?.lowercased() ?? "" }

    /// The word joining the comparison to "yesterday", e.g. "than".
    var connector: String { headlineLines.dropFirst().first?.lowercased() ?? "" }
}

#Preview {
    OutlookHeaderView(outlook: .sample)
        .padding()
}
