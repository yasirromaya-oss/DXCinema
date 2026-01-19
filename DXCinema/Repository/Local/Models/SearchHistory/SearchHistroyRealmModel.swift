//
//  SearchHistroyRealmModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 5/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import RealmSwift

class SearchHistoryRealmModel: Object {
    @objc dynamic var title = ""
    @objc dynamic var type = ""
    @objc dynamic var date = NSDate()
    override static func primaryKey() -> String? {
        return "title"
    }
}
