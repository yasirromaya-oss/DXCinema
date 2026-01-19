//
//  SeachrNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum SearchNetworkRouter: URLRequestConvertible {
    
    case search(page:Int, type:String, title:String)
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.search)!
        switch self {
        case .search(let page, let type, let title):
            components.queryItems = [
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "type", value: type),
                URLQueryItem(name: "title", value: title)
            ]
        }
        return components.url!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
