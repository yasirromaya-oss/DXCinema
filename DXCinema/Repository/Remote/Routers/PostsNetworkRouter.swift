//
//  SeachrNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum PostsNetworkRouter: URLRequestConvertible {
    
    case posts(ids:[Int])
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.posts)!
        switch self {
        case .posts(let ids):
            let idsString = ids.map { String($0) }.joined(separator: ",")
            components.queryItems = [URLQueryItem(name: "post_ids", value: idsString)]
        }
        return components.url!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
