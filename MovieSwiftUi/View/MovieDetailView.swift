//
//  MovieDetailView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI
import AVKit
import AVFoundation


struct MovieDetailView: View {
    let movieID: Int
    @StateObject private var viewModel = MovieDetailViewModel()
    @State private var showTrailer = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                MovieBackdropView(
                    backdropURL: viewModel.movieDetail?.backdropURL,
                    trailerKey: viewModel.trailerKey,
                    showTrailer: $showTrailer
                )
                
                MovieHeaderView(
                    posterURL: viewModel.movieDetail?.posterURL,
                    rating: viewModel.movieDetail?.rating,
                    title: viewModel.movieDetail?.title ?? "Loading...",
                    genres: viewModel.movieDetail?.genres ?? []
                )
                
                if let languageCode = viewModel.movieDetail?.originalLanguage,
                   let runtime = viewModel.movieDetail?.runtime,
                   let releaseDate = viewModel.movieDetail?.releaseDate {
                    MovieInfoView(
                        languageCode: languageCode,
                        runtime: runtime,
                        releaseDate: viewModel.formattedDate(from: releaseDate)
                    )
                    .padding(.top, -100)
                    .padding(.horizontal)
                }
                
                if let overview = viewModel.movieDetail?.overview {
                    MovieOverviewView(overview: overview)
                        .padding(.top, -60)
                }
                if !viewModel.cast.isEmpty || viewModel.director != nil {
                    CastView(
                        director: viewModel.director,
                        directorImageURL: viewModel.directorImageURL,
                        cast: viewModel.cast
                    )
                    .padding(.top, 20)
                }
                
                if !viewModel.similarMovies.isEmpty || !viewModel.reviews.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        if !viewModel.similarMovies.isEmpty {
                            Text("Similar Movies")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.yellow)
                                .padding(.leading, 10)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(viewModel.similarMovies) { similar in
                                        NavigationLink {
                                            MovieDetailView(movieID: similar.id)
                                        } label: {
                                            MovieCardView(
                                                title: similar.title,
                                                posterPath: similar.posterPath
                                            )
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        if !viewModel.reviews.isEmpty {
                            ReviewsView(reviews: viewModel.reviews)
                                .padding(.top, 20)
                        }
                    }
                    .padding(.top, 20)
                }
            }
            .padding(.bottom, 30)
        }
        .background(Color.black)
        .edgesIgnoringSafeArea(.top)
        .onAppear {
            Task {
                await viewModel.fetchDetailAndSimilar(movieID: movieID)
                await viewModel.loadCredits(movieID: movieID)
            }
        }
    }
}
