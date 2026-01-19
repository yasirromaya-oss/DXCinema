//
//  WritersWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class WritersWorker {
    private let networkLayer = NetworkLayer()
    
    func getWriters(completionHandler: @escaping (NetworkResult<WritersModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "writers", limit: 15), decodeToType: WritersModel.self, completionHandler: completionHandler)
    }
}
