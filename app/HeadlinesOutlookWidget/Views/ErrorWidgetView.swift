//
//  ErrorWidgetView.swift
//  Headlines
//
//  Created by Sean Conroy on 03/08/2026.
//

import SwiftUI
import WidgetKit

struct ErrorWidgetView: View {

    @Environment(\.widgetFamily) private var family

    let message: String

    var body: some View {
        VStack(spacing: 0) {
            ImpactIcon(impact: .high, size: 42)

            Text("Unable to load today's report")
                .font(titleFont)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.top, 12)
                .lineLimit(family == .systemSmall ? 2 : 3)

            if family != .systemSmall {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .lineLimit(4)
                    .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }

    private var titleFont: Font {
        family == .systemSmall ? .footnote.weight(.semibold) : .subheadline.weight(.semibold)
    }
}
