//
//  MoviesPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol MoviesPrepareViewProtocol: AnyObject {
    var delegate: MoviesPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol MoviesPrepareViewDelegate: AnyObject {
    var moviesPrepareView: MoviesPrepareViewProtocol? { get set }
    func actionRetry()
}
