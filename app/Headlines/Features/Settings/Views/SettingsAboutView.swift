//
//  SettingsAboutView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI
    
struct SettingsAboutView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionLabelView(text: "About")
            
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .center, spacing: 14) {
                    Group {
                        Image("Launch-Icon")
                            .resizable()
                    }
                    .aspectRatio(1, contentMode: .fit)
                    .frame(width: 52, height: 52)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Headlines")
                            .font(.headline.weight(.semibold))
                        Text("Just the important stuff.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    Spacer(minLength: 0)
                }
                
                Text("Headlines are AI-generated summaries providing a quick overview of significant global developments, but they may omit context or later updates.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .innerCard()
        }
    }
}

#Preview {
    SettingsAboutView()
}
