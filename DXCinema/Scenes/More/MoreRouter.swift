//
//  MoreRouter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class MoreRouter: MoreRouterProtocol,TabBarViewProtocol {
    weak var viewController: UIViewController?
    var tabIcon:UIImage = UIImage(named:"menu")!
    var tabTitle:String = "More".localized()
    
    
    func configuredViewController() -> UIViewController {
        
        let router: MoreRouterProtocol = MoreRouter()
        let view = MoreTableViewController(style: .grouped)
        let presenter: MorePresenterProtocol = MorePresenter(view: view, router: router)
        
        // Connecting
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        
        return view as UIViewController
    }
    
    func navigateToAccount(from view: MoreViewProtocol?) {
        let feedbackView = FeedbackRouter.createModule()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(feedbackView, animated: true)
        }
    }
    
    func navigateToFeedback(from view: MoreViewProtocol?) {
        let feedbackView = FeedbackRouter.createModule()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(feedbackView, animated: true)
        }
    }
    
    func navigateToDownloads(from view: MoreViewProtocol?) {
        let downloadView = DownloadMangerViewController()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(downloadView, animated: false)
        }
    }
    
    func navigateToHistroy(from view: MoreViewProtocol?) {
        let historyRouter = HistoryRouter.createModule()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(historyRouter, animated: true)
        }
    }
    
    func navigateToFavorite(from view: MoreViewProtocol?) {
        let favoirteView = FavoirteRouter.createModule()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(favoirteView, animated: true)
        }
    }
    
    func navigateToNotifiaction(from view: MoreViewProtocol?) {
        let notificationView = NotificationRouter.createModule()
        
        if let viewController = view as? MoreTableViewController {
            viewController.navigationController?.pushViewController(notificationView, animated: true)
        }
    }
    
}
