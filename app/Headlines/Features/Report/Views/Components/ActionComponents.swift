//
//  PagerComponents.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

// MARK: - Scroll container

struct ActionScrollView<Content: View>: View {
    
    let onRefresh: () -> Void
    @ViewBuilder let content: () -> Content

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                content()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(minHeight: proxy.size.height, alignment: .bottom)
                    .padding(.horizontal, 20)
                    .iPadReadableContent(maxWidth: 1120)
            }
            .refreshable { onRefresh() }
        }
    }
}

// MARK: - Navigation button

struct ActionButton: View {
    
    let title: String
    var leadingIcon: String? = nil
    var trailingIcon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let leadingIcon {
                    Image(systemName: leadingIcon)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                Text(title)
                    .font(.subheadline)
                if let trailingIcon {
                    Spacer()
                    Image(systemName: trailingIcon)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color("Background"))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color(.gray).opacity(0.35), lineWidth: 0.5)
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Proportional two-button row

struct SplitActionRow<Leading: View, Trailing: View>: View {
    
    let leadingRatio: CGFloat
    @ViewBuilder let leading: () -> Leading
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        GeometryReader { proxy in
            let spacing: CGFloat = 10
            let availableWidth = max(proxy.size.width - spacing, 0)
            let clampedRatio = min(max(leadingRatio, 0), 1)
            let leadingWidth = availableWidth * clampedRatio

            HStack(spacing: spacing) {
                leading().frame(width: leadingWidth)
                trailing().frame(width: availableWidth - leadingWidth)
            }
        }
        .frame(height: 48)
    }
}
