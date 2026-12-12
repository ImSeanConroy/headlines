//
//  ErrorPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct ErrorPage: View {
    
    let message: String
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 0) {

            ImpactIcon(impact: .high, size: 40)

            Text("Unable to load today's outlook")
                .font(.headline.weight(.medium))
                .foregroundStyle(.primary)
                .padding(.top, 12)

            Text("Something went wrong while fetching the latest reports.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 4)
                .frame(maxWidth: 280)

            Button("Try again", action: onRetry)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Color(.systemBackground))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.primary)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.top, 16)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ErrorPage(
        message: "Example",
        onRetry: {}
    )
}
