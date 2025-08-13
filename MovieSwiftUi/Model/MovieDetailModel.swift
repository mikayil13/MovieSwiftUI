//
//  MovieDetailModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
struct MovieDetail: Decodable {
    let title: String
    let overview: String
    let releaseDate: String?
    let rating: Double?
    let posterPath: String?
    let backdropPath: String?
    let runtime: Int?
    let originalLanguage: String?
    let genres: [Genre]?

    var posterURL: URL? {
        guard let path = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(path)")
    }

    var backdropURL: URL? {
        guard let path = backdropPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w780\(path)")
    }

    private enum CodingKeys: String, CodingKey {
        case title, overview, genres
        case releaseDate = "release_date"
        case rating = "vote_average"
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case originalLanguage = "original_language"
        case runtime
    }
}
struct Genre: Identifiable, Decodable {
    let id: Int
    let name: String
}

