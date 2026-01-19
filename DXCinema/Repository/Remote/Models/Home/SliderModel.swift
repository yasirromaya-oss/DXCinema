//
//  SliderModel.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 1/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - SliderModel
struct SliderModel: Codable {
    let slider: [Slider]?
}

// MARK: - Slider
struct Slider: Codable {
    let id, postID: Int?
    let title, type: String?
    let cover: String?

    enum CodingKeys: String, CodingKey {
        case id
        case postID = "post_id"
        case title, type, cover
    }
}

