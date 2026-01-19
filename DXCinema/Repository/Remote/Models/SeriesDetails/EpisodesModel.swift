//
//  EpisodesModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - EpisodesModel
struct EpisodesModel: Codable {
    let episodes: [Episode]?
}

// MARK: - Episode
struct Episode: Codable {
    let id, postID: Int?
    let title: String?
    let views, runtime: Int?
    let videos: [Video]?
    let subtitles: [Subtitle]?
    
    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title, views, runtime, videos, subtitles
    }
}
