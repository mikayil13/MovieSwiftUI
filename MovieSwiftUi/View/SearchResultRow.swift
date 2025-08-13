//
//  SearchResultRow.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct SearchResultRow: View {
    let movie: Movie

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            AsyncImage(url: movie.posterURL) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
                    .frame(width: 90, height: 135)
            }
            .frame(width: 90, height: 135)
            .cornerRadius(8)
            .shadow(radius: 2)

            VStack(alignment: .leading, spacing: 6) {
                Text(movie.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                HStack(spacing: 8) {
                    if let date = movie.releaseDate, !date.isEmpty {
                        Label(date, systemImage: "calendar")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    if let rating = movie.voteAverage {
                        Label("\(String(format: "%.1f", rating))/10", systemImage: "star.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                    }

                    if let lang = movie.originalLanguage, !lang.isEmpty {
                        Label(Locale.current.localizedString(forLanguageCode: lang) ?? lang.uppercased(),
                              systemImage: "globe")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                if let overview = movie.overview, !overview.isEmpty {
                    Text(overview)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .lineLimit(3)
                        .padding(.top, 2)
                }
            }
            Spacer()
        }
        .padding(.vertical, 6)
    }
}



//#Preview {
//    SearchResultRow()
//}
