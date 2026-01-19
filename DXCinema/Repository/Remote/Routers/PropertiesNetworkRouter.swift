//
//  GenresNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum PropertiesNetworkRouter: URLRequestConvertible {
    
    case property(lang:String,propertyType:String, limit:Int)
    case propertyPagination(page:Int,lang:String,propertyType:String, limit:Int)
    
    var url: URL {
        var components: URLComponents
        switch self {
        case .property(let lang, let propertyType, let limit):
            components = URLComponents(string: Constants.baseURL + Constants.properties)!
            components.queryItems = [
                URLQueryItem(name: "lang", value: lang),
                URLQueryItem(name: "property_type", value: propertyType),
                URLQueryItem(name: "limit", value: String(limit))
            ]
        case .propertyPagination(let page, let lang, let propertyType, let limit):
            components = URLComponents(string: Constants.baseURL + Constants.propertiesPagination)!
            components.queryItems = [
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "lang", value: lang),
                URLQueryItem(name: "property_type", value: propertyType),
                URLQueryItem(name: "limit", value: String(limit))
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
