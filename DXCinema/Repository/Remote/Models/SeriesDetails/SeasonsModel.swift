//
//  SeasonsModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - SeasonsModel
struct SeasonsModel: Codable {
    let seasons: [Season]?
}

// MARK: - Season
struct Season: Codable {
    let id, postID: Int?
    let title, imdbRating: String?
    let views: Int?
    let trailer: String?
    let cover: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title
        case imdbRating = "imdb_rating"
        case views, trailer, cover
    }
}
