//
//  LoadingPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct LoadingPage: View {
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color("Background"))
            
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.separator), lineWidth: 0.5)
                    )
                    .frame(width: 40, height: 40)

                ProgressView()
                    .tint(.secondary)
            }

            Text("Loading today's outlook...")
                .font(.headline)
                .foregroundStyle(.primary)
                .padding(.top, 12)

            Text("Gathering the latest reports and insights")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    LoadingPage()
}
