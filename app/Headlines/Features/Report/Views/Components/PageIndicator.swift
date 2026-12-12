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
                    .fill(index == current ? Color.primary : Color.secondary.opacity(0.25))
                    .frame(width: index == current ? 28 : 10, height: 4)
                    .animation(.easeInOut(duration: 0.2), value: current)
            }
        }
    }
}

#Preview {
    PageIndicator(current: 0, total: 3)
}
