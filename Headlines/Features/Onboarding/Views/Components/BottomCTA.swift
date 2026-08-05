//
//  BottomCTA.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//

import SwiftUI  

struct BottomCTA: View {
    let isLast: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(isLast ? "Get Started" : "Continue")
                .font(.system(size: 16, weight: .medium))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
        }
        .foregroundStyle(Color(.systemBackground))
        .background(Color.primary)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
