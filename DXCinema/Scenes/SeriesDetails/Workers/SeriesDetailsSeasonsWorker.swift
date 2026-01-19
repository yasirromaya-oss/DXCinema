//
//  SeriesDetailsSeasons.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsSeasonsWorker {
    private let networkLayer = NetworkLayer()
    
    func getSeasons(id:Int, completionHandler: @escaping (NetworkResult<SeasonsModel>) -> ()) {
        networkLayer.request(SeasonsNetworkRouter.seasonsDetails(seriesId: id), decodeToType: SeasonsModel.self, completionHandler: completionHandler)
    }
    
}
