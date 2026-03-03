//
//  APIClient.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case decodingFailed
    case networkError(Error)
    case offline

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .decodingFailed:   
            return "Failed to decode response"
        case .networkError(let e):
            return e.localizedDescription
        case .offline:         
            return "No internet connection"
        }
    }
}

final class APIClient {
    static let shared = APIClient()
    private init() {}

    func fetch<T: Decodable>(_ type: T.Type, from urlString: String) async throws -> T {
        guard let url = URL(string: urlString) else { throw APIError.invalidURL }
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch is DecodingError {
            throw APIError.decodingFailed
        } catch {
            throw APIError.networkError(error)
        }
    }
}
