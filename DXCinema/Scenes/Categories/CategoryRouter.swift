//
//  CategoryRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class CategoryRouter: CategoryRouterProtocol,TabBarViewProtocol {
    
    weak var viewController: UIViewController?
    var tabIcon: UIImage = #imageLiteral(resourceName: "myalbums")
    var tabTitle: String = "Categories".localized()
    
    func configuredViewController() -> UIViewController {
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.scrollDirection = .vertical
        layout.headerReferenceSize = CGSize(width: UIScreen.main.bounds.width, height: 100)
        
        
        let view = CategoryCollectionViewController(collectionViewLayout: layout)
        
        let interactor = CategoryInteractor()
        let router = CategoryRouter()
        let presenter = CategoryPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToCategoryDetails(from view: CategoryViewProtocol?, propertyType: [String], propertyID: [Int]) {
        
        let categoryDetails = CategoryDetailsRouter.createModule(propertyType: propertyType, propertyID: propertyID)
        
        if let viewController = view as? CategoryCollectionViewController {
            viewController.navigationController?.pushViewController(categoryDetails, animated: true)
        }
    }
    
}
