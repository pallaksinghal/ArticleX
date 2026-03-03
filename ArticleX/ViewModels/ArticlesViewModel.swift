//
//  ArticlesViewModel.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import Foundation
import Combine

@MainActor
final class ArticlesViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service: ArticleServiceProtocol
    // Simple in-memory cache
    private var cachedArticles: [Article]?

    init(service: ArticleServiceProtocol = ArticleService()) {
        self.service = service
    }

    func loadArticles(forceRefresh: Bool = false) async {
        // Return cache if available and not forcing refresh
        if !forceRefresh, let cached = cachedArticles {
            self.articles = cached
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            let fetched = try await service.fetchArticles()
            self.articles = fetched
            self.cachedArticles = fetched
        } catch {
            self.errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
