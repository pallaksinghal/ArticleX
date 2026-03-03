//
//  ArticleRowView.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import SwiftUI

struct ArticleRowView: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Thumbnail
            AsyncImage(url: URL(string: article.urlToImage ?? "")) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure, .empty:
                    Rectangle()
                        .foregroundStyle(Color.secondary.opacity(0.2))
                        .overlay {
                            Image(systemName: "newspaper")
                                .foregroundStyle(.secondary)
                        }
                @unknown default:
                    ProgressView()
                }
            }
            .frame(width: 90, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Text content
            VStack(alignment: .leading, spacing: 4) {
                Text(article.source.name)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.blue)

                Text(article.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                    .foregroundStyle(.primary)

                Text(article.formattedDate)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 4)
    }
}
