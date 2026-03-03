//
//  Article.swift.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import Foundation

struct ArticleResponse: Codable {
    let articles: [Article]
}

struct Article: Codable, Identifiable {
    let id = UUID()
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?

    enum CodingKeys: String, CodingKey {
        case source, author, title, description
        case url, urlToImage, publishedAt, content
    }

    var formattedDate: String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: publishedAt) else { return publishedAt }
        let display = DateFormatter()
        display.dateStyle = .medium
        display.timeStyle = .short
        return display.string(from: date)
    }

    var isValid: Bool {
        title != "[Removed]" && url != "https://removed.com"
    }
}

struct Source: Codable {
    let id: String?
    let name: String
}

