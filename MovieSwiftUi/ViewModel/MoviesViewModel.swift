//
//  MoviesViewModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
@MainActor
class MoviesViewModel: ObservableObject {
    @Published var trending: [Movie] = []
    @Published var popular: [Movie] = []
    @Published var upcoming: [Movie] = []
    @Published var topRated: [Movie] = []
    
    private let service = MovieService()
    
    func fetchAll() async {
        do {
            async let trendingMovies = service.fetchMovies(endpoint: .trendingMovies)
            async let popularMovies = service.fetchMovies(endpoint: .popularMovies)
            async let upcomingMovies = service.fetchMovies(endpoint: .upcomingMovies)
            async let topRatedMovies = service.fetchMovies(endpoint: .topRatedMovies)
            
            trending = try await trendingMovies
            popular = try await popularMovies
            upcoming = try await upcomingMovies
            topRated = try await topRatedMovies
            
        } catch {
            print("Error fetching movies: \(error)")
            trending = []
             popular = []
            upcoming = []
            topRated = []
        }
    }
}
