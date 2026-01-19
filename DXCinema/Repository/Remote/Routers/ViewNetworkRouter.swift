//
//  Pdd.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum PostViewNetworkRouter: URLRequestConvertible {
    
    case view(id:Int)
    
    var url: URL {
        switch self {
        case .view(let id):
            return URL(string: Constants.baseURL + Constants.view + "/" + id.description)!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        return urlRequest
    }
}
