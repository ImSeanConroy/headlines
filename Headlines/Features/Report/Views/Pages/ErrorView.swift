//
//  ErrorView.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI
import SwiftUI

struct ErrorView: View {
    let message: String
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.red.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.red.opacity(0.3), lineWidth: 0.5)
                    )
                    .frame(width: 40, height: 40)

                Image(systemName: "exclamationmark.triangle")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundStyle(.red)
            }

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
    ErrorView(message: "Example", onRetry: {})
}
