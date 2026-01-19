//
//  CategoryPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol CategoryPrepareViewProtocol: AnyObject {
    var delegate: CategoryPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol CategoryPrepareViewDelegate: AnyObject {
    var categoryPrepareView: CategoryPrepareViewProtocol? { get set }
    func actionRetry()
}
