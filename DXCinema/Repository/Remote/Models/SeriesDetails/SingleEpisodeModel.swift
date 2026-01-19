//
//  SingleEpisodeModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - SingleEpisodeModel
struct SingleEpisodeModel: Codable {
    let episode: SingleEpisode?
}

// MARK: - Episode
struct SingleEpisode: Codable {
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
