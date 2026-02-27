//
//  ContentView.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 32) {
                
                TopBarView()
                
                if viewModel.isLoading {
                    Spacer()
                    
                    ProgressView()
                    
                    Spacer()
                } else {
                    Spacer()

                    EditorialHeaderView(
                        title: "about the same",
                        description: "Markets are holding steady, but geopolitical risks remain elevated."
                    )

                    Spacer()

                    VStack(spacing: 10) {
                        ForEach(viewModel.news) { item in
                            NewsCardView(item: item)
                        }
                    }
                }
            }
            .padding(.horizontal, 22)
            .padding(.top, 18)
            .padding(.bottom, 32)
        }
        .task {
            await viewModel.loadNews()
        }
    }
}

#Preview {
    ContentView()
}
