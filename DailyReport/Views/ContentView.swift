//
//  ContentView.swift
//  DailyReport
//
//  Created by Sean Conroy on 27/02/2026.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = NewsViewModel()
    
    private var formattedDate: String {
        Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day().year())
    }
    
    var body: some View {
        NavigationStack {
            List {
                HeaderView(
                    title: "about the same",
                    description: "Markets remain steady while geopolitical tensions and macroeconomic signals."
                )
 
                if !viewModel.news.isEmpty {
                    Section() {
                        ForEach(viewModel.news) { item in
                            SignalRow(item: item)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .contentMargins(.top, 0, for: .scrollContent)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "plus")
                }
            }
        }
        .task {
            await viewModel.loadNews()
        }
    }
}

#Preview {
    ContentView()
}
