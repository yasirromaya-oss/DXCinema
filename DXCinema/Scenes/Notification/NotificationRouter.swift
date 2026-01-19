//
//  NotificationRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class NotificationRouter: NotificationRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createModule() -> UIViewController {
       
        let view = NotificationTableViewController(style: .plain)
        
        let interactor = NotificationInteractor()
        let router = NotificationRouter()
        let presenter = NotificationPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToMovieDetails(from view: NotificationViewProtocol?, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        if let viewController = view as? NotificationTableViewController {
            viewController.navigationController?.pushViewController(movieDetailsView, animated: true)
            
        }
    }
    
    func navigateToSeriesDetails(from view: NotificationViewProtocol?, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        if let viewController = view as? NotificationTableViewController {
            viewController.navigationController?.pushViewController(seriesDetailsView, animated: true)
            
        }
    }

}
