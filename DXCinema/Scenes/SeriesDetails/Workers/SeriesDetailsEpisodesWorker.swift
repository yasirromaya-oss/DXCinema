//
//  SeriesDetailsEpisodesWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsEpisodesWorker {
    private let networkLayer = NetworkLayer()
    
    func getEpisodes(id:Int, completionHandler: @escaping (NetworkResult<EpisodesModel>) -> ()) {
        networkLayer.request(EpisodesNetworkRouter.episodesDetails(seasonsId: id), decodeToType: EpisodesModel.self, completionHandler: completionHandler)
    }
}
