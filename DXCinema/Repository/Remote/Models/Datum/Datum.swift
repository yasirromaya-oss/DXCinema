//
//  Datum.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - Datum
struct Datum: Codable {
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
