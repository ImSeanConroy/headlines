//
//  CountdownTimer.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct CountdownTimer: View {

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = remainingInterval(at: context.date)
            let (h, m, s) = components(from: remaining)

            HStack(spacing: 6) {
                Image(systemName: "clock")
                Text(String(format: "%02d:%02d:%02d", h, m, s))
                    .monospacedDigit()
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
            .accessibilityLabel("Time until 07:00 UTC in \(h) hours, \(m) minutes, \(s) seconds")
        }
    }

    /// The next upcoming 07:00 UTC — today if it hasn't happened yet, otherwise tomorrow.
    private var countdownTargetDate: Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!

        let now = Date()
        var components = calendar.dateComponents([.year, .month, .day], from: now)
        components.hour = 7
        components.minute = 0
        components.second = 0

        let todayTarget = calendar.date(from: components)!
        return todayTarget > now ? todayTarget : calendar.date(byAdding: .day, value: 1, to: todayTarget)!
    }

    private func remainingInterval(at now: Date) -> TimeInterval {
        max(0, countdownTargetDate.timeIntervalSince(now))
    }

    private func components(from interval: TimeInterval) -> (hours: Int, minutes: Int, seconds: Int) {
        let total = Int(interval)
        return (total / 3600, (total % 3600) / 60, total % 60)
    }
}

#Preview {
    CountdownTimer()
}
