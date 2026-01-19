//
//  ProductionsWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class MovieDetailsWorker {
    private let networkLayer = NetworkLayer()
    
    func getMovie(id:Int, completionHandler: @escaping (NetworkResult<MovieDetailsModel>) -> ()) {
        networkLayer.request(MoviesDetailsNetworkRouter.moviesDetails(lang: locale ?? "en" ,movieId: id), decodeToType: MovieDetailsModel.self, completionHandler: completionHandler)
    }
    
}
