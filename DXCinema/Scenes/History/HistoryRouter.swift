//
//  HistoryRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class HistoryRouter: HistoryRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createModule() -> UIViewController {
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.scrollDirection = .vertical
        
        
        let view = HistoryCollectionViewController(collectionViewLayout: layout)
        
        let interactor = HistoryInteractor()
        let router = HistoryRouter()
        let presenter = HistoryPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToMovieDetails(from view: HistoryViewProtocol?, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        if let viewController = view as? HistoryCollectionViewController {
            viewController.navigationController?.pushViewController(movieDetailsView, animated: true)
            
        }
    }
    
    func navigateToSeriesDetails(from view: HistoryViewProtocol?, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        if let viewController = view as? HistoryCollectionViewController {
            viewController.navigationController?.pushViewController(seriesDetailsView, animated: true)
            
        }
    }
    
}
