//
//  SeachrNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum NotificationNetworkRouter: URLRequestConvertible {
    
    case notification
    
    var url: URL {
        return URL(string: Constants.baseURL + Constants.notifications)!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
