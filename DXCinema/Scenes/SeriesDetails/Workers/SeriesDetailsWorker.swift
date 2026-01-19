//
//  ProductionsWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsWorker {
    private let networkLayer = NetworkLayer()
    
    func getSeries(id:Int, completionHandler: @escaping (NetworkResult<SeriesDetailsModel>) -> ()) {
        networkLayer.request(SeriesDetailsNetworkRouter.seriesDetails(lang: locale ?? "en", seriesId: id), decodeToType: SeriesDetailsModel.self, completionHandler: completionHandler)
    }
    
}
