//
//  SearchRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class SearchRouter: SearchRouterProtocol {
    weak var viewController: UIViewController?
    
    func createModule(homeView:HomeTableViewController) -> UISearchController {
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        
        
        layout.scrollDirection = .vertical
        
        
        let resultsController = SearchCollectionViewController(collectionViewLayout: layout)
        
        let searchController = UISearchController(searchResultsController: resultsController)
        searchController.searchBar.tintColor = .white
        searchController.searchBar.scopeButtonTitles = ["Movies".localized(), "Series".localized()]
        searchController.searchBar.selectedScopeButtonIndex = -1
        
        searchController.hidesNavigationBarDuringPresentation = true
        searchController.searchResultsUpdater = resultsController
        searchController.searchBar.delegate = resultsController
        searchController.obscuresBackgroundDuringPresentation = true
        searchController.searchBar.placeholder = "Search for movie or serise".localized()
        
        
        let interactor = SearchInteractor()
        let router = SearchRouter()
        let presenter = SearchPresenter(view: resultsController, interactor: interactor, router: router, homeView: homeView)
        resultsController.presenter = presenter
        interactor.presenter = presenter
        router.viewController = resultsController
        return searchController
    }
    
    func navigateToMovieDetails(from view: HomeTableViewController, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        view.navigationController?.pushViewController(movieDetailsView, animated: true)
    }
    
    func navigateToSeriesDetails(from view: HomeTableViewController, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        view.navigationController?.pushViewController(seriesDetailsView, animated: true)
    }
        
}
