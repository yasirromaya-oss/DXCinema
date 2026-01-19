//
//  HomeRouter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class HomeRouter: HomeRouterProtocol,TabBarViewProtocol {
    
    weak var viewController: UIViewController?
    var tabIcon:UIImage = UIImage(named:"home")!
    var tabTitle:String = "Home".localized()
    
    
    func configuredViewController() -> UIViewController {
        
        
        var interactor: HomeInteractorInputProtocol = HomeInteractor()
        let router: HomeRouterProtocol = HomeRouter()
        let view: HomeViewProtocol = HomeTableViewController(style: .plain)
        let presenter: HomePresenterProtocol & HomeInteractorOutputProtocol = HomePresenter(view: view, interactor: interactor, router: router)
        
        // Connecting
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view as! UIViewController
    }
    
    func navigateToMovieDetails(from view: HomeViewProtocol?, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        if let viewController = view as? HomeTableViewController {
            viewController.navigationController?.pushViewController(movieDetailsView, animated: true)
            
        }
    }
    
    func navigateToSeriesDetails(from view: HomeViewProtocol?, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        if let viewController = view as? HomeTableViewController {
            viewController.navigationController?.pushViewController(seriesDetailsView, animated: true)
            
        }
    }
    
    func connectToSearch(from view: HomeViewProtocol?) {
        if let viewController = view as? HomeTableViewController {
            let searchView = SearchRouter()
            let view = searchView.createModule(homeView: viewController)
            viewController.navigationItem.searchController = view
            viewController.definesPresentationContext = true
            viewController.extendedLayoutIncludesOpaqueBars = true
        }
    }
    
}
