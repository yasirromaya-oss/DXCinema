//
//  PosterCollectionNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum PosterCollectionNetworkRouter: URLRequestConvertible {
    
    case collection(page:Int, lang:String)
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.collections)!
        switch self {
        case .collection(let page, let lang):
            components.queryItems = [
                URLQueryItem(name: "limit", value: "4"),
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "lang", value: lang)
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
