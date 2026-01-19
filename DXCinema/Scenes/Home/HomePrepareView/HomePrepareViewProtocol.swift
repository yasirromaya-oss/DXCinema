//
//  HandleViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol HomePrepareViewProtocol: AnyObject {
    var delegate: HomePrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol HomePrepareViewDelegate: AnyObject {
    var homePrepareView: HomePrepareViewProtocol? { get set }
    func actionRetry()
}
