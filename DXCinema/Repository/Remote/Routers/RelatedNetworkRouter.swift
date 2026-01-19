//
//  RelatedNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/28/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum RelatedNetworkRouter: URLRequestConvertible {
    
    case related(postId:Int)
    
    var url: URL {
        switch self {
        case .related(let postId):
            return URL(string: Constants.baseURL + Constants.related + "/" + postId.description)!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
