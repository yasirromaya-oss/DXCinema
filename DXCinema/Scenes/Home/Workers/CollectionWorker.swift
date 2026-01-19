//
//  MostWorker.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


class CollectionWorker {
    private let networkLayer = NetworkLayer()
    
    func getCollection(page:Int, completionHandler: @escaping (NetworkResult<CollectionsModel>) -> ()) {
        networkLayer.request(PosterCollectionNetworkRouter.collection(page: page, lang: locale ?? "en"), decodeToType: CollectionsModel.self, completionHandler: completionHandler)
    }
}

