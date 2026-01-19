//
//  DirectorsWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class DirectorsWorker {
    private let networkLayer = NetworkLayer()
    
    func getDirectors(completionHandler: @escaping (NetworkResult<DirectorsModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "directors", limit: 15), decodeToType: DirectorsModel.self, completionHandler: completionHandler)
    }
}
