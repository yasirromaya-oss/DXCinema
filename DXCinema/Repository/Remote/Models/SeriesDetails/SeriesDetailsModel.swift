//
//  SeriesModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - SeriesModel
struct SeriesDetailsModel: Codable {
    let series: Series?
}

// MARK: - Series
struct Series: Codable {
    let id, postID: Int?
    let title, imdbRating: String?
    let views: Int?
    let poster: String?
    let released: String?
    let year: Int?
    let rated, plot: String?
    let genres, countries, productions, actors,directors, writers: [Property]?

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title
        case imdbRating = "imdb_rating"
        case views, poster, released, year, rated, plot, genres, countries, productions, actors, directors, writers
    }
}


