//
//  MovieAPI.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation

enum MovieAPI:Equatable  {
    
    static let baseURL = "https://api.themoviedb.org/3"
    
    case trendingMovies
    case popularMovies
    case upcomingMovies
    case topRatedMovies
    case movieDetail(id: Int)
    case similarMovies(id: Int)
    case movieCredits(id: Int)
    case movieReviews(id: Int)
    case movieVideos(id: Int)
    case searchMovies(query: String)

    
    var path: String {
        switch self {
        case .trendingMovies:
              return "trending/movie/day"
        case .popularMovies:
              return "movie/popular"
        case .upcomingMovies:
              return "movie/upcoming"
        case .topRatedMovies:
              return "movie/top_rated"
        case .movieDetail(let id):
              return "movie/\(id)"
        case .similarMovies(let id):
            return "movie/\(id)/similar"
        case .movieCredits(let id):
               return "movie/\(id)/credits"
        case .movieReviews(let id):
               return "movie/\(id)/reviews"
        case .movieVideos(id: let id):
            return "movie/\(id)/videos"
        case .searchMovies:
               return "search/movie"

        }
    }
    
    var url: URL? {
        switch self {
        case .searchMovies(let query):
            let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            let urlString = "\(MovieAPI.baseURL)/\(path)?language=en-US&query=\(encodedQuery)&page=1"
            return URL(string: urlString)
        default:
            var urlString = "\(MovieAPI.baseURL)/\(path)?language=en-US"
            if self != .movieDetail(id: 0) && self != .similarMovies(id: 0) {
                urlString += "&page=1"
            }
            return URL(string: urlString)
        }
    }
}
