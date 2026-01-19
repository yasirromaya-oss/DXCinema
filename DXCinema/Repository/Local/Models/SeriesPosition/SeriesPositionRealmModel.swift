//
//  SeriesPositionRealmModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/9/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import RealmSwift

class SeriesPositionRealmModel: Object {
    @objc dynamic var id = 0
    @objc dynamic var seasonIndex = 0
    @objc dynamic var episodeIndex = 0
    override static func primaryKey() -> String? {
        return "id"
    }
}
