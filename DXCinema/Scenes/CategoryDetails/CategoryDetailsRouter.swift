//
//  CategoryDetailsRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class CategoryDetailsRouter: CategoryDetailsRouterProtocol {
    
    weak var viewController: UIViewController?
    
    static func createModule(propertyType: [String], propertyID: [Int]) -> UIViewController {
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.scrollDirection = .vertical
        
        
        let view = CategoryDetailsCollectionViewController(collectionViewLayout: layout)
        
        let interactor = CategoryDetailsInteractor()
        let router = CategoryDetailsRouter()
        let presenter = CategoryDetailsPresenter(view: view, interactor: interactor, router: router, propertyType: propertyType, propertyID: propertyID )
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToMovieDetails(from view: CategoryDetailsViewProtocol?, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        if let viewController = view as? CategoryDetailsCollectionViewController {
            viewController.navigationController?.pushViewController(movieDetailsView, animated: true)
            
        }
    }
    
    func navigateToSeriesDetails(from view: CategoryDetailsViewProtocol?, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        if let viewController = view as? CategoryDetailsCollectionViewController {
            viewController.navigationController?.pushViewController(seriesDetailsView, animated: true)
            
        }
    }

}
