//
//  CategoryWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class CategoryWorker {
    private let networkLayer = NetworkLayer()
    
    func getCountries(completionHandler: @escaping (NetworkResult<CountriesModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "countries", limit: 200), decodeToType: CountriesModel.self, completionHandler: completionHandler)
    }
    
    func getGenre(completionHandler: @escaping (NetworkResult<GenresModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "genres", limit: 200), decodeToType: GenresModel.self, completionHandler: completionHandler)
    }
}
