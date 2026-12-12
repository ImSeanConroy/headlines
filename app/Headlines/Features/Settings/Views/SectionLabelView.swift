//
//  SectionLabelView.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

struct SectionLabelView: View {
    
    let text: String
    
    var body: some View {
        Text(text.uppercased())
            .font(.footnote.weight(.medium))
            .foregroundStyle(.secondary)
            .kerning(0.8)
    }
}

#Preview {
    SectionLabelView(text: "Example")
}
