//
//  Cards.swift
//  Headlines
//
//  Created by Sean Conroy on 07/08/2026.
//

import SwiftUI

extension View {
    func outCard() -> some View {
        self
            .padding(16)
            .background(Color("Background"))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(Color(.gray).opacity(0.5), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.1), radius: 12, y: 4)
    }
}

extension View {
    func innerCard() -> some View {
        self
            .padding(12)
            .background(Color("Background"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color(.gray).opacity(0.5), lineWidth: 0.5)
            )
            .shadow(color: .black.opacity(0.1), radius: 12, y: 4)
    }
}
