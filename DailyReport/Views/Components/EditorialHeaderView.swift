//
//  EditorialHeaderView.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct EditorialHeaderView: View {
    
    let title: String
    let description: String
    
    private var formattedDate: String {
        Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day().year())
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            
            Text(formattedDate)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.gray)
            
            VStack(alignment: .leading) {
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
                .foregroundStyle(.gray)
                .lineSpacing(5)
                .padding(.trailing)
        }
    }
}

#Preview {
    EditorialHeaderView(
        title: "Example",
        description: "Example"
    )
        .padding(.horizontal)
}
