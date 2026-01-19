//
//  SearchPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol SearchPrepareViewProtocol: AnyObject {
    var delegate: SearchPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol SearchPrepareViewDelegate: AnyObject {
    var searchPrepareView: SearchPrepareViewProtocol? { get set }
    func actionRetry()
}
