//
//  VideoResponseModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
struct VideoResponse: Decodable {
    let results: [Video]
}

struct Video: Decodable, Identifiable {
    let id: String
    let key: String
    let site: String
    let type: String
}
