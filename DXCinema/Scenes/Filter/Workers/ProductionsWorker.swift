//
//  ProductionsWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class ProductionsWorker {
    private let networkLayer = NetworkLayer()
    
    func getProductions(completionHandler: @escaping (NetworkResult<ProductionsModel>) -> ()) {
        networkLayer.request(PropertiesNetworkRouter.property(lang: locale ?? "en", propertyType: "productions", limit: 15), decodeToType: ProductionsModel.self, completionHandler: completionHandler)
    }
}
