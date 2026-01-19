//
//  CategoryDetailsWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class CategoryDetailsWorker {
    private let networkLayer = NetworkLayer()
    
    func getResult(page:Int, type: String, propertyType: [String], propertyID: [Int], sortType: String, sortBy: String, completionHandler: @escaping (NetworkResult<ResultModel>) -> ()) {
        networkLayer.request(ResultPosterCollectionNetworkRouter.result(page: page, type: type, propertyType: propertyType, propertyID: propertyID, sortType: sortType, sortBy: sortBy), decodeToType: ResultModel.self, completionHandler: completionHandler)
    }
}
