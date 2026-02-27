//
//  TopBarView.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct TopBarView: View {
    var body: some View {
        HStack {
            Spacer()
            
            Image(systemName: "gearshape")
                .font(.system(size: 16))
                .foregroundStyle(.gray)
        }
    }
}

#Preview {
    TopBarView()
        .padding(.horizontal)
}
