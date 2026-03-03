//
//  ArticleDetailView.swift
//  ArticleX
//
//  Created by Singhal, Pallak on 03/03/26.
//

import SwiftUI

struct ArticleDetailView: View {
    let article: Article

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Hero Image
                AsyncImage(url: URL(string: article.urlToImage ?? "")) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure, .empty:
                        Rectangle()
                            .foregroundStyle(Color.secondary.opacity(0.15))
                            .overlay {
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundStyle(.secondary)
                            }
                    @unknown default:
                        ProgressView()
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 240)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .clipped()

                VStack(alignment: .leading, spacing: 12) {
                    // Source + Date
                    HStack {
                        Label(article.source.name, systemImage: "newspaper.fill")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.blue)
                        Spacer()
                        Text(article.formattedDate)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    // Title
                    Text(article.title)
                        .font(.title2)
                        .fontWeight(.bold)

                    // Author
                    if let author = article.author {
                        Text("By \(author)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Divider()

                    // Description
                    if let description = article.description {
                        Text(description)
                            .font(.body)
                            .foregroundStyle(.primary)
                    }

                    // Content
                    if let content = article.content {
                        Text(content)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }

                    // Read full article
                    if let url = URL(string: article.url) {
                        Link(destination: url) {
                            Label("Read Full Article", systemImage: "safari.fill")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .padding(.top, 8)
                    }
                }
                .padding(.horizontal)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
