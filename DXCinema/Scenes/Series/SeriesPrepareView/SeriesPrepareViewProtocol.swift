//
//  SeriesPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol SeriesPrepareViewProtocol: AnyObject {
    var delegate: SeriesPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol SeriesPrepareViewDelegate: AnyObject {
    var seriesPrepareView: SeriesPrepareViewProtocol? { get set }
    func actionRetry()
}
