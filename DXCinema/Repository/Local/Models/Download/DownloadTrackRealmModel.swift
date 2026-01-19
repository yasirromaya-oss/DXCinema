//
//  DownloadTrackRealmModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/11/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import RealmSwift

class DownloadTrackRealmModel: Object {
    @objc dynamic var id = 0
    @objc dynamic var title = ""
    @objc dynamic var fileSize = ""
    @objc dynamic var videoUrl = ""
    @objc dynamic var subtitleUrl:String? = nil
    override static func primaryKey() -> String? {
        return "id"
    }
}

