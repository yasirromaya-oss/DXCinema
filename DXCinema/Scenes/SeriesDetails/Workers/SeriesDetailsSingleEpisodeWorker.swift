//
//  SeriesDetailsSingleEpisodeWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsSingleEpisodeWorker {
    private let networkLayer = NetworkLayer()
    
    func getEpisodes(seasonsId:Int, episodeId:Int, completionHandler: @escaping (NetworkResult<SingleEpisodeModel>) -> ()) {
        networkLayer.request(SingleEpisodeNetworkRouter.episodeDetails(seasonsId: seasonsId, episodeId: episodeId), decodeToType: SingleEpisodeModel.self, completionHandler: completionHandler)
    }
}
