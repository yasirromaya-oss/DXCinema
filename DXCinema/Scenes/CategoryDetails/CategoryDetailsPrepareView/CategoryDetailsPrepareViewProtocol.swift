//
//  CategoryDetailsPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol CategoryDetailsPrepareViewProtocol: AnyObject {
    var delegate: CategoryDetailsPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol CategoryDetailsPrepareViewDelegate: AnyObject {
    var categoryDetailsPrepareView: CategoryDetailsPrepareViewProtocol? { get set }
    func actionRetry()
}
