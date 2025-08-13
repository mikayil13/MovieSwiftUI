//
//  MovieCardView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct MovieCardView: View {
    let title: String
    let posterPath: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let posterPath = posterPath,
               let url = URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)") {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        Rectangle()
                            .fill(Color.white.opacity(0.3))
                            .frame(width: 120, height: 180)
                            .cornerRadius(12)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 180)
                            .clipped()
                            .cornerRadius(12)
                    case .failure(_):
                        Rectangle()
                            .fill(Color.red.opacity(0.3))
                            .frame(width: 120, height: 180)
                            .cornerRadius(12)
                    }
                }
            } else {
                Rectangle()
                    .fill(Color.green.opacity(0.7))
                    .frame(width: 120, height: 180)
                    .cornerRadius(12)
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(.white)
                .lineLimit(1)
                .frame(width: 120, alignment: .leading)
        }
    }
}

#Preview {
    MovieCardView(title: "trading", posterPath: "/kqjL17yufvn9OVLyXYpvtyrFfak.jpg")
}
