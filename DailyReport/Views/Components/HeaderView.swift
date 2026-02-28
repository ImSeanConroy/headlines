//
//  HeaderView.swift
//  DailyReport
//
//  Created by Sean Conroy on 28/02/2026.
//

import SwiftUI

struct HeaderView: View {
    
    let title: String
    let description: String
    
    private var formattedDate: String {
        Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day().year())
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(formattedDate.uppercased())
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.secondary)
    
            VStack(alignment: .leading, spacing: 1) {
                Text("Today’s outlook is")
                    .font(.system(size: 30, weight: .bold))
    
                Text(title)
                    .font(.system(size: 30, weight: .bold))
                    .foregroundStyle(.secondary)
            
                Text("as yesterday")
                    .font(.system(size: 30, weight: .bold))
            }
            Text(description)
                .font(.system(size: 16))
                .foregroundStyle(.secondary)
                .lineSpacing(4)
                .padding(.top, 4)
        }
        .listRowBackground(Color.clear)
    }
}

#Preview {
    HeaderView(
        title: "Example",
        description: "Markets remain steady while geopolitical tensions and macroeconomic signals continue to shape near-term sentiment."
    )
    .padding(.horizontal)
}


