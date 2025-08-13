//
//  MovieHeaderView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct MovieHeaderView: View {
    let posterURL: URL?
    let rating: Double?
    let title: String
    let genres: [Genre]  

    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            if let url = posterURL, let rating = rating {
                PosterWithRibbon(posterURL: url, rating: rating)
                    .padding(.leading)
                    .offset(y: -100)
            }
            
            VStack(alignment: .leading, spacing: 12) {
                Text(title)
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                    .padding(.top, -18)
                    .lineLimit(2)
                    .minimumScaleFactor(0.7) 

                if !genres.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(genres) { genre in
                                Text(genre.name)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 6)
                                    .background(Color.yellow)
                                    .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
    }
}
