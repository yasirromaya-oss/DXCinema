//
//  SuggestionModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 3/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct NotificationModel: Codable {
    let notifications: [Notification]?
}

struct Notification: Codable {
    let id: Int?
    let title, body: String?
    let modelType: String?
    let modelID: Int?
    let image: String?

    enum CodingKeys: String, CodingKey {
        case id, title, body
        case modelType = "model_type"
        case modelID = "model_id"
        case image
    }
}
