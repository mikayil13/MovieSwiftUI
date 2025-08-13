//
//  SearchView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search movies...", text: $viewModel.query)
                        .textFieldStyle(PlainTextFieldStyle())
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .onSubmit {
                            Task { await viewModel.search() }
                        }
                }
                .padding(10)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding()

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        if viewModel.query.isEmpty && !viewModel.lastViewedMovies.isEmpty {
                            Text("Recently Viewed Movies")
                                .font(.headline)
                                .padding(.horizontal)

                            VStack(spacing: 12) {
                                ForEach(viewModel.lastViewedMovies) { movie in
                                    NavigationLink(destination: MovieDetailView(movieID: movie.id).environmentObject(viewModel)) {
                                        SearchResultRow(movie: movie)
                                            .padding(.horizontal)
                                    }
                                    .simultaneousGesture(TapGesture().onEnded {
                                        viewModel.addLastViewedMovie(movie)
                                    })
                                    Divider()
                                }
                            }
                            .padding(.horizontal)
                        }
                        if viewModel.query.isEmpty {
                            Text("Please enter a movie name to start searching.")
                                .foregroundColor(.gray)
                                .italic()
                                .multilineTextAlignment(.center)
                                .padding()
                        } else if viewModel.isLoading {
                            ProgressView()
                                .padding()
                        } else if let error = viewModel.errorMessage {
                            Text("Error: \(error)")
                                .foregroundColor(.red)
                                .padding()
                        } else if viewModel.results.isEmpty {
                            Text("No results found for \"\(viewModel.query)\".")
                                .foregroundColor(.gray)
                                .padding()
                        } else {
                            LazyVStack(spacing: 12) {
                                ForEach(viewModel.results) { movie in
                                    NavigationLink(destination: MovieDetailView(movieID: movie.id).environmentObject(viewModel)) {
                                        SearchResultRow(movie: movie)
                                            .padding(.horizontal)
                                    }
                                    .simultaneousGesture(TapGesture().onEnded {
                                        viewModel.addLastViewedMovie(movie)
                                    })
                                }
                            }
                        }
                    }
                    .padding(.top)
                }

                Spacer()
            }
            .navigationTitle("Search")
        }
    }
}
extension Movie {
    var posterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w200\(path)")
    }
}
