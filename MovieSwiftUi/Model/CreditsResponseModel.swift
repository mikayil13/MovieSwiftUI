//
//  CreditsResponseModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
struct CreditsResponse: Decodable {
    let cast: [CastMember]
    let crew: [CrewMember]
}

struct CastMember: Decodable, Identifiable {
    let id: Int
    let name: String
    let character: String
    let profilePath: String?
    let role: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, character, role
        case profilePath = "profile_path"
    }
    
    var profileImageURL: URL? {
        guard let path = profilePath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w200\(path)")
    }
}

struct CrewMember: Decodable, Identifiable {
    let id: Int
    let name: String
    let job: String
    let profilePath: String?

      enum CodingKeys: String, CodingKey {
          case id, name, job
          case profilePath = "profile_path"
      }
  }
