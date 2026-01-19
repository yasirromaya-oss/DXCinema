//
//  GenreWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class GenreWorker {
    private let networkLayer = NetworkLayer()
    
    func getGenre(completionHandler: @escaping (NetworkResult<GenresModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "genres", limit: 15), decodeToType: GenresModel.self, completionHandler: completionHandler)
    }
    
}
