//
//  ImpactBadge.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ImpactBadge: View {
    let impact: Impact

    var body: some View {
        Text(impact.label)
            .font(.caption2.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(impact.color.opacity(0.15))
            .foregroundStyle(impact.color)
            .clipShape(.capsule)
    }
}
