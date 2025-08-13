//
//  SectionView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct SectionView: View {
    let title: String
    let movies: [Movie]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.title2)
                .bold()
                .foregroundColor(.yellow)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 16) {
                    ForEach(movies) { movie in
                        NavigationLink {
                            MovieDetailView(movieID: movie.id)
                        } label: {
                            MovieCardView(title: movie.title, posterPath: movie.posterPath)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .scrollTargetBehavior(.paging)
        }
    }
}

#Preview {
    SectionView(title: "Trending", movies: [])
}
