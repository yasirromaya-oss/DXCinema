//
//  ActoresWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class ActorsWorker {
    private let networkLayer = NetworkLayer()
    
    func getActors(completionHandler: @escaping (NetworkResult<ActorsModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "actors", limit: 15), decodeToType: ActorsModel.self, completionHandler: completionHandler)
    }
}
