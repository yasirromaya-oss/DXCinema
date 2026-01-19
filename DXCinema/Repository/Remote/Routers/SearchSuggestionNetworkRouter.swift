//
//  SeachrNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum SearchSuggestionNetworkRouter: URLRequestConvertible {
    
    case suggestion(title:String)
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.suggestion)!
        switch self {
        case .suggestion(let title):
            components.queryItems = [URLQueryItem(name: "title", value: title)]
        }
        return components.url!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
