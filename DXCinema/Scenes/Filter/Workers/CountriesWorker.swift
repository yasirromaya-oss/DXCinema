//
//  CountriesWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class CountriesWorker {
    private let networkLayer = NetworkLayer()
    
    func getCountries(completionHandler: @escaping (NetworkResult<CountriesModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "countries", limit: 15), decodeToType: CountriesModel.self, completionHandler: completionHandler)
    }
}
