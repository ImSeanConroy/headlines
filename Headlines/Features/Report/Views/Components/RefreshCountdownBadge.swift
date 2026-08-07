//
//  RefreshCountdownBadge.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct RefreshCountdownBadge: View {
    private var countdownTargetDate: Date = FeedService.nextRefreshDate(from: Date())

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = remainingInterval(at: context.date)

            HStack(spacing: 6) {
                Image(systemName: "clock")
                VStack(alignment: .leading, spacing: 1) {
                    Text(format(remaining))
                        .monospacedDigit()
                }
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color("Background"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.gray).opacity(0.35), lineWidth: 0.5)
            )
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Time until \(targetLabel) in \(accessibilityText(for: remaining))")
        }
    }

    private var targetLabel: String {
        let formatter = DateFormatter()
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "HH:mm 'UTC'"
        return formatter.string(from: countdownTargetDate)
    }

    private func remainingInterval(at now: Date) -> TimeInterval {
        max(0, countdownTargetDate.timeIntervalSince(now))
    }

    private func format(_ interval: TimeInterval) -> String {
        let totalSeconds = max(Int(interval), 0)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }

    private func accessibilityText(for interval: TimeInterval) -> String {
        let totalSeconds = max(Int(interval), 0)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return "\(hours) hours, \(minutes) minutes, \(seconds) seconds"
    }
}
