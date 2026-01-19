//
//  FilterPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol FilterPrepareViewProtocol: AnyObject {
    var delegate: FilterPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol FilterPrepareViewDelegate: AnyObject {
    var filterPrepareView: FilterPrepareViewProtocol? { get set }
    func actionRetry()
}
