//
//  MoviesRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class MoviesRouter: MoviesRouterProtocol,TabBarViewProtocol {
    
    weak var viewController: UIViewController?
    var tabIcon: UIImage = #imageLiteral(resourceName: "video_call")
    var tabTitle: String = "Movies".localized()
    
    func configuredViewController() -> UIViewController {
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.scrollDirection = .vertical
        
        
        let view = MoviesCollectionViewController(collectionViewLayout: layout)
        
        let interactor = MoviesInteractor()
        let router = MoviesRouter()
        let presenter = MoviesPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToMovieDetails(from view: MoviesViewProtocol?, id: Int) {
        let movieDetailsView = MovieDetailsRouter.createModule(id: id)
        
        if let viewController = view as? MoviesCollectionViewController {
            viewController.navigationController?.pushViewController(movieDetailsView, animated: true)
            
        }
    }
    
    func presentFilter(from view: MoviesViewProtocol?, sender: UIBarButtonItem) {
        let filterView = FilterRouter().createModule()
        
        if let viewController = view as? MoviesCollectionViewController {
            
            ((filterView as! UINavigationController).viewControllers[0] as! FilterTableViewController).doneFilter = viewController.doneFilter
            
            filterView.preferredContentSize = CGSize(width: viewController.view.frame.width * 0.7, height: viewController.view.frame.height * 0.6)
            filterView.modalPresentationStyle = .popover
            if let pres = filterView.presentationController {
                pres.delegate = viewController
            }
            viewController.present(filterView, animated: true)
            if let pop = filterView.popoverPresentationController {
                pop.sourceView = sender.value(forKey: "view") as? UIView
                pop.sourceRect = (sender.value(forKey: "view") as! UIView).bounds
            }
            
        }
    }
}
