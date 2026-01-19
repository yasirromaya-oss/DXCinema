//
//  SeriesDetailsNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum SeriesDetailsNetworkRouter: URLRequestConvertible {
    
    case seriesDetails(lang:String, seriesId:Int)
    
    var url: URL {
        switch self {
        case .seriesDetails(let param):
            var components = URLComponents(string: Constants.baseURL + Constants.seriesDetails + "/" + param.seriesId.description)!
            components.queryItems = [URLQueryItem(name: "lang", value: param.lang)]
            return components.url!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
