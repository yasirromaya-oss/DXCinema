//
//  RelatedModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/28/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - RelatedModel
struct RelatedModel: Codable {
    let result: [Result]?
}

// MARK: - Result
struct Result: Codable {
    let id, postID: Int?
    let title, imdbRating: String?
    let type: String?
    let views: Int?
    let poster: String?

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title
        case imdbRating = "imdb_rating"
        case type, views, poster
    }
}
