//
//  MovieDetailsModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/28/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - MovieDetailsModel
struct MovieDetailsModel: Codable {
    let movie: Movie?
}

// MARK: - Movie
struct Movie: Codable {
    let id, postID: Int?
    let title, imdbRating: String?
    let views: Int?
    let poster, cover: String?
    let released: String?
    let year: Int?
    let rated: String?
    let runtime: Int?
    let plot, trailer: String?
    let genres, countries, productions, actors, directors, writers: [Property]?
    let videos: [Video]?
    let subtitles: [Subtitle]?
    
    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title
        case imdbRating = "imdb_rating"
        case views, poster, cover, released, year, rated, runtime, plot, trailer, genres, countries, productions, actors, directors, writers, videos, subtitles
    }
}

// MARK: - Subtitle
struct Subtitle: Codable {
    let id: Int?
    let label: String?
    let url: String?
}

// MARK: - Video
struct Video: Codable {
    let id: Int?
    let quality: String?
    let url: String?
}
