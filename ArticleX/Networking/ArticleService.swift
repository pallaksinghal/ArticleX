//
//  ArticleService.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import Foundation

protocol ArticleServiceProtocol {
    func fetchArticles() async throws -> [Article]
}

final class ArticleService: ArticleServiceProtocol {
    private let endpoint = "https://mocki.io/v1/50422b19-547f-41c0-b623-e82d886ad264"

    func fetchArticles() async throws -> [Article] {
        let response = try await APIClient.shared.fetch(ArticleResponse.self, from: endpoint)
        return response.articles.filter { $0.isValid }
    }
}
