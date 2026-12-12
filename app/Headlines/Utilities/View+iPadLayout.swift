//
//  View+iPadLayout.swift
//  Countdown
//
//  Created by Sean Conroy on 01/03/2026.
//

import SwiftUI

private struct iPadReadableContentModifier: ViewModifier {
    let maxWidth: CGFloat

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private var isRegularWidth: Bool {
        horizontalSizeClass == .regular
    }

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: isRegularWidth ? maxWidth : .infinity)
            .frame(maxWidth: .infinity, alignment: .center)
    }
}

extension View {
    func iPadReadableContent(maxWidth: CGFloat = 860) -> some View {
        modifier(iPadReadableContentModifier(maxWidth: maxWidth))
    }
}
