//
//  MovieModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
struct MovieResponse: Codable {
    let results: [Movie]
}

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double?
    let overview: String?
    let originalLanguage: String?
    
    
    
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case posterPath = "poster_path"
        case releaseDate = "release_date"    
        case voteAverage = "vote_average"
        case originalLanguage = "original_language"
        case overview
        
    }
    var languageName: String {
        guard let code = originalLanguage, !code.isEmpty else { return "—" }
        // locale istifadə edərək tam language adı gətir
        return Locale.current.localizedString(forLanguageCode: code) ?? code.uppercased()
    }
}
extension Movie {
    var rating: Double? {
        voteAverage
    }
}

