//
//  FilterSortViewModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct FilterSortViewModel {
    var presenter: FilterPresenterProtocol?
    var sort:[SortDataModel]
    var sortBy:[SortByDataModel]
    var sortPosition:Int
    var sortByPosition:Int
}
