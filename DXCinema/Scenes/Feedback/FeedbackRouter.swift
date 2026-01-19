//
//  FeedbackRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class FeedbackRouter: FeedbackRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createModule() -> UIViewController {
       
        let view = FeedbackTableViewController(style: .plain)
        
        let interactor = FeedbackInteractor()
        let router = FeedbackRouter()
        let presenter = FeedbackPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }

}
