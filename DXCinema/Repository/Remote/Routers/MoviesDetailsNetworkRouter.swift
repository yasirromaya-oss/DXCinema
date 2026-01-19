//
//  MoviesDetailsNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/28/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum MoviesDetailsNetworkRouter: URLRequestConvertible {
    
    case moviesDetails(lang:String, movieId:Int)
    
    var url: URL {
        switch self {
        case .moviesDetails(let param):
            var components = URLComponents(string: Constants.baseURL + Constants.movieDetails + "/" + param.movieId.description)!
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
