//
//  SeriesDetailsEpisodesViewModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct SeriesDetailsEpisodesViewModel {
    var presenter: SeriesDetailsPresenterProtocol?
    var indexPath:IndexPath
    var name: String
    var image: String
    var runtime: Int
    var isSelected:Bool
}
