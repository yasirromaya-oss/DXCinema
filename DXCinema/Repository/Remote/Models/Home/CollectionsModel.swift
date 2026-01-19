//
//  CollectionsModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - CollectionsModel
struct CollectionsModel: Codable {
    let collections: Collections?
}

// MARK: - Collections
struct Collections: Codable {
    let data: [CollectionsDatum]?
    let next: String?
    let total, currentPage, lastPage: Int?
    let hasMorePages: Bool?
}

// MARK: - Datum
struct CollectionsDatum: Codable {
    let id: Int?
    let label: String?
    let type: ContentType?
    let posts: [Post]?
}

// MARK: - Post
struct Post: Codable {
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

enum ContentType: String, Codable {
    case movies = "movies"
    case series = "series"
}
