//
//  OutlookPage.swift
//  Headlines
//
//  Created by Sean Conroy on 12/04/2026.
//

import SwiftUI

struct OutlookPage: View {
    
    let outlook: Outlook
    let onRefresh: () -> Void
    let onNext: () -> Void

    var body: some View {
        ActionScrollView(onRefresh: onRefresh) {
            VStack(alignment: .leading, spacing: 20) {
                OutlookHeaderView(outlook: outlook)
                ActionButton(title: "Next", trailingIcon: "chevron.right", action: onNext)
            }
            .padding(.bottom, 12)
        }
    }
}

#Preview {
    OutlookPage(
        outlook: .sample,
        onRefresh: {},
        onNext: {}
    )
}
