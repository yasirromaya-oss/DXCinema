//
//  Property.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/21/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - Property
struct Property: Codable {
    let id: Int?
    let name: String?
    let image: String?
    let postCounter: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, name, image
        case postCounter = "post_counter"
    }
}
