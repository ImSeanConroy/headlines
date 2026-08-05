//
//  OnboardingView.swift
//  Headlines
//
//  Created by Sean Conroy on 14/04/2026.
//

import SwiftUI

struct OnboardingView: View {
   let onFinish: () -> Void

   @State private var currentPage = 0

   private let steps: [OnboardingStep] = [
       .init(
           title: "All the information that matters",
           subtitle: "Get a daily outlook and a structured feed of the most important signals — no noise, no clutter."
       ),
       .init(
           title: "Stay ahead with daily outlook",
           subtitle: "Receive a short notification each morning summarising what changed and what matters."
       ),
       .init(
           title: "Add the widget to your home screen",
           subtitle: "See your daily outlook at a glance without opening the app — always up to date, always visible."
       )
   ]

   var body: some View {
       GeometryReader { proxy in
           ScrollView {
               VStack(alignment: .leading, spacing: 32) {
                   PageIndicator(current: currentPage, total: steps.count)
                   
                   VStack(alignment: .leading, spacing: 18) {
                       VStack(alignment: .leading, spacing: 14) {
                           ZStack {
                               RoundedRectangle(cornerRadius: 14)
                                   .fill(Color(red: 0.8, green: 0.1, blue: 0.1).opacity(0.1))
                                   .overlay(
                                       RoundedRectangle(cornerRadius: 14)
                                           .stroke(Color(red: 0.8, green: 0.1, blue: 0.1).opacity(0.3), lineWidth: 1)
                                   )
                                   .frame(width: 52, height: 52)

                               Image(systemName: "exclamationmark.triangle")
                                   .font(.system(size: 24, weight: .medium))
                                   .foregroundStyle(Color(red: 0.8, green: 0.1, blue: 0.1))
                           }

                           Text(steps[currentPage].title)
                               .font(.title.weight(.semibold))
                               .lineLimit(nil)
                               .fixedSize(horizontal: false, vertical: true)
                       }

                       Text(steps[currentPage].subtitle)
                           .font(.subheadline)
                           .foregroundStyle(.secondary)
                           .lineSpacing(4)
                   }
               }
               .frame(minHeight: proxy.size.height, alignment: .top)
               .frame(maxWidth: .infinity, alignment: .leading)
               .padding(.horizontal, 20)
               .padding(.top, 20)
               .padding(.bottom, 140)
               .iPadReadableContent(maxWidth: 680)
           }
           .safeAreaInset(edge: .bottom) {
               BottomCTA(
                   isLast: currentPage == steps.count - 1,
                   action: {
                       if currentPage == steps.count - 1 {
                           Haptics.success()
                           onFinish()
                       } else {
                           withAnimation(.easeInOut(duration: 0.2)) {
                               currentPage += 1
                           }
                       }
                   }
               )
               .padding(.horizontal, 20)
               .padding(.bottom, 24)
               .background(.background)
           }
       }
   }
}

#Preview {
   OnboardingView(onFinish: {})
}
