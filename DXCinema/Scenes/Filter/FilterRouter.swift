//
//  FilterRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class FilterRouter:FilterRouterProtocol {
    weak var viewController: UIViewController?
    
    
    func createModule() -> UIViewController {
        
        let view = FilterTableViewController(style: .grouped)
        
        let interactor = FilterInteractor()
        let router = FilterRouter()
        let presenter = FilterPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        
        let navigationController = UINavigationController(rootViewController: view)
        
        
        navigationController.navigationBar.isTranslucent = true
        navigationController.navigationBar.barStyle = .black
        navigationController.navigationBar.tintColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        
        return navigationController
    }
    
}
