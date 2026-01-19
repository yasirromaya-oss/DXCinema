//
//  SeriesDetailsPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol SeriesDetailsPrepareViewProtocol: AnyObject {
    var delegate: SeriesDetailsPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol SeriesDetailsPrepareViewDelegate: AnyObject {
    var seriesDetailsPrepareView: SeriesDetailsPrepareViewProtocol? { get set }
    func actionRetry()
}
