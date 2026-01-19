//
//  SearchWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SearchWorker {
    private let networkLayer = NetworkLayer()
    
    func getResult(page:Int, type: String, title: String, completionHandler: @escaping (NetworkResult<ResultModel>) -> ()) {
        networkLayer.request(SearchNetworkRouter.search(page: page,type: type, title: title), decodeToType: ResultModel.self, completionHandler: completionHandler)
    }
}
