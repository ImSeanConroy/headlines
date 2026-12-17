//
//  PageIndicator.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//

import SwiftUI

struct PageIndicator: View {

    let current: Int
    let total: Int

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<total, id: \.self) { index in
                Capsule()
                    .fill(index == current ? Theme.foreground : Theme.border)
                    .frame(width: index == current ? 20 : 6, height: 6)
                    .animation(.easeInOut(duration: 0.2), value: current)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Page \(current + 1) of \(total)")
    }
}

#Preview {
    PageIndicator(current: 0, total: 3)
}
