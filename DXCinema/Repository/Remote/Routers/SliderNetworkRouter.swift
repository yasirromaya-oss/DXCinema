//
//  MixsNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/11/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

enum SliderNetworkRouter: URLRequestConvertible {
    
    case slider
    
    var url: URL {
        return URL(string: Constants.baseURL + Constants.slider)!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
