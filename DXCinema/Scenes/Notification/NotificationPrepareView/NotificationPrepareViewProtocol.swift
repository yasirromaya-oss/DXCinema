//
//  NotificationPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol NotificationPrepareViewProtocol: AnyObject {
    var delegate: NotificationPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol NotificationPrepareViewDelegate: AnyObject {
    var notificationPrepareView: NotificationPrepareViewProtocol? { get set }
    func actionRetry()
}
