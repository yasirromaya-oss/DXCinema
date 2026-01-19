//
//  EpisodesNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum EpisodesNetworkRouter: URLRequestConvertible {
    
    case episodesDetails(seasonsId:Int)
    
    var url: URL {
        switch self {
        case .episodesDetails(let seasonsId):
            return URL(string: Constants.baseURL + Constants.seasons + "/" + seasonsId.description + Constants.episodes + "/full")!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}

