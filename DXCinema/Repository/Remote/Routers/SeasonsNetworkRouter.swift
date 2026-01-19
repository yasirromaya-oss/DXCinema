//
//  SeasonsNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum SeasonsNetworkRouter: URLRequestConvertible {
    
    case seasonsDetails(seriesId:Int)
    
    var url: URL {
        switch self {
        case .seasonsDetails(let seriesId):
            return URL(string: Constants.baseURL + Constants.seriesDetails + "/" + seriesId.description + Constants.seasons)!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}

