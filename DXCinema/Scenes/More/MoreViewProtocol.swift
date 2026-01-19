//
//  MoreProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol MoreViewProtocol: AnyObject {
    var presenter: MorePresenterProtocol? { get set }
    func reloadData()
}

protocol MorePresenterProtocol: AnyObject {
    var view: MoreViewProtocol? { get set }
    var router: MoreRouterProtocol? { get set }
    
    func viewDidLoad()
    var numberOfFeatures: Int { get }
    func featuresConfigure(cell: FeaturesTableViewCell, indexPath: IndexPath)
    func featuresCellDidClicked(indexPath: IndexPath)
    
}

protocol MoreRouterProtocol: AnyObject {
    func navigateToAccount(from view: MoreViewProtocol?)
    func navigateToFeedback(from view: MoreViewProtocol?)
    func navigateToDownloads(from view: MoreViewProtocol?)
    func navigateToHistroy(from view: MoreViewProtocol?)
    func navigateToFavorite(from view: MoreViewProtocol?)
    func navigateToNotifiaction(from view: MoreViewProtocol?)
}
