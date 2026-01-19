//
//  NotificationWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class NotificationWorker {
    private let networkLayer = NetworkLayer()
    
    func getResult(completionHandler: @escaping (NetworkResult<NotificationModel>) -> ()) {
        networkLayer.request(NotificationNetworkRouter.notification, decodeToType: NotificationModel.self, completionHandler: completionHandler)
    }
}
