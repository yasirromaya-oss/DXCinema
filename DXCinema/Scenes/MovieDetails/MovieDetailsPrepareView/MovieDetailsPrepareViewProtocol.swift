//
//  MovieDetailsPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol MovieDetailsPrepareViewProtocol: AnyObject {
    var delegate: MovieDetailsPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol MovieDetailsPrepareViewDelegate: AnyObject {
    var movieDetailsPrepareView: MovieDetailsPrepareViewProtocol? { get set }
    func actionRetry()
}
