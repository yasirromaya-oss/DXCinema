//
//  SeachrNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/27/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum CategoryNetworkRouter: URLRequestConvertible {
    
    case category(type:String, genreID:Int, countryID:Int)
    case next(page:Int, type:String, genreID:Int, countryID:Int)
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.filter)!
        var queryItems: [URLQueryItem] = []
        
        switch self {
        case .category(let type, let genreID, let countryID):
            queryItems.append(URLQueryItem(name: "type", value: type))
            queryItems.append(URLQueryItem(name: "genre_id", value: String(genreID)))
            queryItems.append(URLQueryItem(name: "country_id", value: String(countryID)))
        case .next(let page, let type, let genreID, let countryID):
            queryItems.append(URLQueryItem(name: "page", value: String(page)))
            queryItems.append(URLQueryItem(name: "type", value: type))
            queryItems.append(URLQueryItem(name: "genre_id", value: String(genreID)))
            queryItems.append(URLQueryItem(name: "country_id", value: String(countryID)))
        }
        
        components.queryItems = queryItems
        return components.url!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
