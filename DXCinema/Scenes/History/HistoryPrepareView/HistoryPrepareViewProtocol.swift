//
//  HistoryPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol HistoryPrepareViewProtocol: AnyObject {
    var delegate: HistoryPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol HistoryPrepareViewDelegate: AnyObject {
    var historyPrepareView: HistoryPrepareViewProtocol? { get set }
    func actionRetry()
}
