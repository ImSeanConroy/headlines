//
//  OutlookHeaderView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct OutlookHeaderView: View {
    let outlook: Outlook

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {

            VStack(alignment: .leading, spacing: 14) {
                Text(outlook.date.uppercased())
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
                    .kerning(0.8)
                
                Text(
                    "Today's outlook is \(Text(outlook.headlineLines[0]).foregroundStyle(.secondary)) \(Text(outlook.headlineLines[1]).foregroundStyle(.primary)) yesterday"
                )
                .font(.title.weight(.semibold))
                
            }
            
            Text(outlook.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(4)
        }
    }
}

#Preview {
    OutlookHeaderView(outlook: Outlook(
        headlineLines: ["worse", "than"],
        date: "Friday 10th April, 2026",
        description: "Markets remain steady while geopolitical tensions and macroeconomic signals continue to shape investor sentiment."
    ))
    .padding()
}
