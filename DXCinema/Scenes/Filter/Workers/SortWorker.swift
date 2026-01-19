//
//  File.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SortWorker {
    private let networkLayer = NetworkLayer()
    
    func getSort(completionHandler: @escaping ([SortDataModel]) -> ()) {
        
        let item1 = SortDataModel(displayTitle: "Ascending".localized(), sortValue: "asc")
        let item2 = SortDataModel(displayTitle: "Descending".localized(), sortValue: "desc")
        
        completionHandler([item1, item2])
    }
    
    func getSortBy(completionHandler: @escaping ([SortByDataModel]) -> ()) {
        
        let item1 = SortByDataModel(displayTitle: "imdb".localized(), sortByValue: "imdb_rating")
        let item2 = SortByDataModel(displayTitle: "views".localized(), sortByValue: "views")
        let item3 = SortByDataModel(displayTitle: "added".localized(), sortByValue: "created_at")
        let item4 = SortByDataModel(displayTitle: "year".localized(), sortByValue: "year")
        
        completionHandler([item1, item2, item3, item4])
    }
}
