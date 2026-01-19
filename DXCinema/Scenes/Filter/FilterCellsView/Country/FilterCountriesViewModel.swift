//
//  CountriesGenreChildViewModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct FilterCountriesViewModel {
    var presenter: FilterPresenterProtocol?
    var datum:[Property]
    var selectedPosition:Int
}
