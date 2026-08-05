//
//  OnboardingStepView.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//
import SwiftUI

struct OnboardingStepView: View {
    let step: OnboardingStep

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            VStack(alignment: .leading, spacing: 14) {
                Text("exampe")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
                    .kerning(0.8)
                    
                Text(
                    "Today's outlook is \(Text("example").foregroundStyle(.secondary))  yesterday"
                    )
                    .font(.title.weight(.semibold))
                }
                    
                Text(step.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
            }
        
            Spacer()
    }
}
