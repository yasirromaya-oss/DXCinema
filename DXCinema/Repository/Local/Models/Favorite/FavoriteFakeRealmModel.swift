//
//  FavoriteRealmModel.swift
//  IQTV
//
//  Created by Yasir N.Ramaya on 4/1/20.
//  Copyright © 2020 Yasir N.Ramaya. All rights reserved.
//

import Foundation
import RealmSwift

class FavoriteFakeRealmModel: Object {
    @objc dynamic var id = 0
    @objc dynamic var date = Date()
    override static func primaryKey() -> String? {
        return "id"
    }
}
