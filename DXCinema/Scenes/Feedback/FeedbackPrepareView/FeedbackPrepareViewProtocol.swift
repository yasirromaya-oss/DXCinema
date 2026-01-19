//
//  FeedbackPrepareViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol FeedbackPrepareViewProtocol: AnyObject {
    var delegate: FeedbackPrepareViewDelegate? { get set }
    
    func showLoading()
    func showError(title:String, subTitle:String)
    func showMessage(title:String, subTitle:String)
    
}

protocol FeedbackPrepareViewDelegate: AnyObject {
    var feedbackPrepareView: FeedbackPrepareViewProtocol? { get set }
    func actionRetry()
}
