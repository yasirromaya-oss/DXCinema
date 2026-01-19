//
//  SeriesRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class SeriesRouter: SeriesRouterProtocol,TabBarViewProtocol {
    
    weak var viewController: UIViewController?
    var tabIcon: UIImage = #imageLiteral(resourceName: "monitor")
    var tabTitle: String = "Series".localized()
    
    func configuredViewController() -> UIViewController {
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        layout.scrollDirection = .vertical
        
        
        let view = SeriesCollectionViewController(collectionViewLayout: layout)
        
        let interactor = SeriesInteractor()
        let router = SeriesRouter()
        let presenter = SeriesPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        return view
    }
    
    func navigateToSeriesDetails(from view: SeriesViewProtocol?, id: Int) {
        let seriesDetailsView = SeriesDetailsRouter.createModule(id: id)
        
        if let viewController = view as? SeriesCollectionViewController {
            viewController.navigationController?.pushViewController(seriesDetailsView, animated: true)
            
        }
    }
    
    func presentFilter(from view: SeriesViewProtocol?, sender: UIBarButtonItem) {
        let filterView = FilterRouter().createModule()
        
        if let viewController = view as? SeriesCollectionViewController {
            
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
