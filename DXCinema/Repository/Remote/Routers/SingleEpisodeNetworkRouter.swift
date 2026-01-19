//
//  EpisodesNetworkRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

enum SingleEpisodeNetworkRouter: URLRequestConvertible {
    
    case episodeDetails(seasonsId:Int, episodeId:Int)
    
    var url: URL {
        switch self {
        case .episodeDetails(let seasonsId, let episodeId):
            return URL(string: Constants.baseURL + Constants.seasons + "/" + seasonsId.description + Constants.episodes + "/" + episodeId.description)!
        }
    }
    
    func asURLRequest() throws -> URLRequest {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
}

