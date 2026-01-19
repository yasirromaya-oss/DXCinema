//
//  SuggestionModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 3/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct SuggestionModel: Codable {
    let suggestion: [Suggestion]?
}

struct Suggestion: Codable {
    let title : String?
    let type : String?
}
