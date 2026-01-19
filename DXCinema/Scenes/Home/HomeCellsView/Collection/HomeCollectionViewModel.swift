//
//  HomeCollectionViewModel.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

struct HomeCollectionViewModel {
    var presenter: HomePresenterProtocol?
    var rowIndexPath:IndexPath
    var title :String?
    var datum: [Post]?
}
