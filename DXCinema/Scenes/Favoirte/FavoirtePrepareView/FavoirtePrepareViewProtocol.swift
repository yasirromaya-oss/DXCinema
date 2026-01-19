//
//  FavoirtePrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol FavoirtePrepareViewProtocol: AnyObject {
    var delegate: FavoirtePrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol FavoirtePrepareViewDelegate: AnyObject {
    var favoirtePrepareView: FavoirtePrepareViewProtocol? { get set }
    func actionRetry()
}
