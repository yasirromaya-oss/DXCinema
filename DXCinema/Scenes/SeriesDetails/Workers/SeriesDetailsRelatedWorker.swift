//
//  File.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsRelatedWorker {
    private let networkLayer = NetworkLayer()
    
    func getRelated(id:Int, completionHandler: @escaping (NetworkResult<RelatedModel>) -> ()) {
        networkLayer.request(RelatedNetworkRouter.related(postId: id), decodeToType: RelatedModel.self, completionHandler: completionHandler)
    }
}
