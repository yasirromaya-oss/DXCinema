//
//  HistoryWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class HistoryWorker {
    private let networkLayer = NetworkLayer()
    
    func getResult(ids:[Int], completionHandler: @escaping (NetworkResult<PostsModel>) -> ()) {
        print(ids)
        networkLayer.request(PostsNetworkRouter.posts(ids: ids), decodeToType: PostsModel.self, completionHandler: completionHandler)
    }
}
