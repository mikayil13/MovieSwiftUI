//
//  ReviewResponseModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
import Foundation
struct ReviewResponse: Decodable {
    let results: [Review]
}

struct Review: Decodable, Identifiable {
    let id: String
    let author: String
    let content: String
    let created_at: String
}
