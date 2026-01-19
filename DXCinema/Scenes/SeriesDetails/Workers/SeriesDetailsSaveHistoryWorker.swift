//
//  SaveHistoryWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/16/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsSaveHistoryWorker {
    
    func saveHistory(_ id:Int) {
        if isIQ {
            let item = HistoryRealmModel()
            item.id = id
            item.date = NSDate()
            DBManager.sharedInstance.addDataUpdate(item: item)
        }else{
            let item = HistoryFakeRealmModel()
            item.id = id
            item.date = NSDate()
            DBManager.sharedInstance.addDataUpdate(item: item)
        }
    }
    
}
