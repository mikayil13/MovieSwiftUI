//
//  MovieService.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
import Alamofire


class MovieService {
    private let token = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlMjI1MzQxNmZhYzBjZDI0NzYyOTFlYjMzYzkyYmViNyIsIm5iZiI6MTY0ODYyMDAzNC4xNTgwMDAyLCJzdWIiOiI2MjQzZjIwMmM1MGFkMjAwNWNkZTk1ZjAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.xs9Bib0qWPDMeB9YXyPkYa4CzmQ5W4-N6rgdaLRPlZc"
    
    private func fetch<T: Decodable>(url: URL) async throws -> T {
        try await withCheckedThrowingContinuation { continuation in
            AF.request(url,
                       method: .get,
                       headers: HTTPHeaders([
                        "Accept": "application/json",
                        "Authorization": "Bearer \(token)"
                       ]))
            .validate()
            .responseDecodable(of: T.self) { response in
                switch response.result {
                case .success(let value):
                    continuation.resume(returning: value)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    func fetchMovies(endpoint: MovieAPI) async throws -> [Movie] {
        guard let url = endpoint.url else { throw URLError(.badURL) }
        let response: MovieResponse = try await fetch(url: url)
        return response.results
    }

    func fetchMovieDetails(movieID: Int) async throws -> MovieDetail {
        guard let url = MovieAPI.movieDetail(id: movieID).url else {
            throw URLError(.badURL)
        }
        let detail: MovieDetail = try await fetch(url: url)

        print("Movie detail fetched: \(detail)")

        return detail
    }

    
    func fetchSimilarMovies(movieID: Int) async throws -> [Movie] {
           guard let url = MovieAPI.similarMovies(id: movieID).url else {
               throw URLError(.badURL)
           }
           let response: MovieResponse = try await fetch(url: url)
           return response.results
       }
    func fetchMovieCredits(movieID: Int) async throws -> CreditsResponse {
         guard let url = MovieAPI.movieCredits(id: movieID).url else {
             throw URLError(.badURL)
         }
         return try await fetch(url: url)
     }
    func fetchMovieReviews(movieID: Int) async throws -> ReviewResponse {
        guard let url = MovieAPI.movieReviews(id: movieID).url else {
            throw URLError(.badURL)
        }
        return try await fetch(url: url)
    }
    func fetchMovieVideos(movieID: Int) async throws -> VideoResponse {
        guard let url = MovieAPI.movieVideos(id: movieID).url else {
            throw URLError(.badURL)
        }
        return try await fetch(url: url)
    }
    func searchMovies(query: String) async throws -> [Movie] {
        guard let url = MovieAPI.searchMovies(query: query).url else {
            throw URLError(.badURL)
        }
        let response: MovieResponse = try await fetch(url: url)
        var seenIDs = Set<Int>()
        let uniqueResults = response.results.filter { movie in
            if seenIDs.contains(movie.id) {
                return false
            } else {
                seenIDs.insert(movie.id)
                return true
            }
        }
        return uniqueResults
    }

}
  
