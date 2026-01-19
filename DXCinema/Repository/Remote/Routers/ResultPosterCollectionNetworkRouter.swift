//
//  ResultPosterCollectionNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum ResultPosterCollectionNetworkRouter: URLRequestConvertible {
    
    case result(page:Int, type:String, propertyType:[String], propertyID:[Int], sortType:String, sortBy:String)
    
    var url: URL {
        var components = URLComponents(string: Constants.baseURL + Constants.filter)!
        switch self {
        case .result(let page, let type, let propertyType, let propertyID, let sortType, let sortBy):
            var queryItems: [URLQueryItem] = [
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "type", value: type),
                URLQueryItem(name: "sort_type", value: sortType),
                URLQueryItem(name: "sort_by", value: sortBy)
            ]
            // Add array parameters
            for propType in propertyType {
                queryItems.append(URLQueryItem(name: "property_type[]", value: propType))
            }
            for propID in propertyID {
                queryItems.append(URLQueryItem(name: "property_id[]", value: String(propID)))
            }
            components.queryItems = queryItems
        }
        return components.url!
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}
