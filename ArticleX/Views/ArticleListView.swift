//
//  ArticleListView.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import SwiftUI

struct ArticleListView: View {
    @StateObject private var viewModel = ArticlesViewModel()
    @StateObject private var networkMonitor = NetworkMonitor.shared
    @State private var searchText = ""

    var filteredArticles: [Article] {
        if searchText.isEmpty { return viewModel.articles }
        return viewModel.articles.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            ($0.description?.localizedCaseInsensitiveContains(searchText) ?? false)
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading articles…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.errorMessage {
                    ContentUnavailableView(
                        "Failed to Load",
                        systemImage: "exclamationmark.triangle",
                        description: Text(error)
                    )
                } else {
                    List(filteredArticles) { article in
                        NavigationLink(destination: ArticleDetailView(article: article)) {
                            ArticleRowView(article: article)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                    }
                    .listStyle(.plain)
                    .refreshable {
                        await viewModel.loadArticles(forceRefresh: true)
                    }
                    .searchable(text: $searchText, prompt: "Search articles…")
                }
            }
            .navigationTitle("ArticleX")
            .toolbar {
                if !networkMonitor.isConnected {
                    ToolbarItem(placement: .status) {
                        Label("Offline", systemImage: "wifi.slash")
                            .foregroundStyle(.orange)
                            .font(.caption)
                    }
                }
            }
            .safeAreaInset(edge: .top) {
                if !networkMonitor.isConnected {
                    HStack {
                        Image(systemName: "wifi.slash")
                        Text("You're offline. Showing cached articles.")
                            .font(.caption)
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color.orange)
                }
            }
        }
        .task {
            await viewModel.loadArticles()
        }
    }
}
