//
//  MovieDetailViewModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
import SwiftUI

@MainActor
class MovieDetailViewModel: ObservableObject {
    @Published var movieDetail: MovieDetail?
    @Published var similarMovies: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var cast: [CastMember] = []
    @Published var director: String?
    @Published var directorProfilePath: String?
    @Published var reviews: [Review] = []
    @Published var videos: [Video] = []
    @Published var trailerKey: String? = nil

    func fetchVideos(movieID: Int) async {
        do {
            let response = try await service.fetchMovieVideos(movieID: movieID)
            self.videos = response.results.filter { $0.site == "YouTube" && $0.type == "Trailer" }
        } catch {
            print("Failed to fetch videos: \(error)")
        }
    }


    func fetchReviews(movieID: Int) async {
        do {
            let response = try await service.fetchMovieReviews(movieID: movieID)
            self.reviews = response.results
        } catch {
            print("Failed to fetch reviews: \(error)")
        }
    }


    var directorImageURL: URL? {
        guard let path = directorProfilePath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w200\(path)")
    }

    func loadCredits(movieID: Int) async {
        do {
            let credits = try await service.fetchMovieCredits(movieID: movieID)
            DispatchQueue.main.async {
                self.cast = Array(credits.cast.prefix(10))
                if let directorCrew = credits.crew.first(where: { $0.job == "Director" }) {
                    self.director = directorCrew.name
                    self.directorProfilePath = directorCrew.profilePath

                    print("Director image URL:", self.directorImageURL?.absoluteString ?? "nil")
                }
            }
        } catch {
            print("Credits loading failed: \(error.localizedDescription)")
        }
    }

    private let service = MovieService()
   
      func fetchMovieDetail(movieID: Int) async {
          do {
              let detail = try await service.fetchMovieDetails(movieID: movieID)
              self.movieDetail = detail
          } catch {
              self.errorMessage = error.localizedDescription
              print("Failed to fetch movie detail: \(error)")
          }
      }
    func fetchDetailAndSimilar(movieID: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            async let detail = service.fetchMovieDetails(movieID: movieID)
            async let similar = service.fetchSimilarMovies(movieID: movieID)
            async let credits = service.fetchMovieCredits(movieID: movieID)
            async let reviewsData = service.fetchMovieReviews(movieID: movieID)
            async let videosData = service.fetchMovieVideos(movieID: movieID)

            let (movieDetailData, similarMoviesData, creditsData, reviewsDataResult, videosDataResult) = try await (detail, similar, credits, reviewsData, videosData)

            movieDetail = movieDetailData
            similarMovies = similarMoviesData
            cast = Array(creditsData.cast.prefix(10))
            director = creditsData.crew.first(where: { $0.job == "Director" })?.name
            reviews = reviewsDataResult.results

            self.videos = videosDataResult.results.filter { $0.site == "YouTube" && $0.type == "Trailer" }
            self.trailerKey = self.videos.first?.key

        } catch {
            errorMessage = error.localizedDescription
            movieDetail = nil
            similarMovies = []
            cast = []
            director = nil
            reviews = []
            print("Failed to fetch movie detail, credits or reviews: \(error)")
        }

        isLoading = false
    }
    func formattedDate(from dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        if let date = formatter.date(from: dateString) {
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
            return formatter.string(from: date)
        }
        return dateString
    }

}
