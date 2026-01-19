//
//  ResultModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

// MARK: - ResultModel
struct ResultModel: Codable {
    let result: Results?
}

// MARK: - Result
struct Results: Codable {
    let data: [Datum]?
    let next: String?
    let total, currentPage, lastPage: Int?
    let hasMorePages: Bool?
}
