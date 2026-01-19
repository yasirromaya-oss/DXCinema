//
//  WritersWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsViewWorker {
    private let networkLayer = NetworkLayer()
    
    func postView(id:Int, completionHandler: @escaping (NetworkResult<FeedbackModel>) -> ()) {
        networkLayer.request(PostViewNetworkRouter.view(id: id), decodeToType: FeedbackModel.self, completionHandler: completionHandler)
    }
}
