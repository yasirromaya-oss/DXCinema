//
//  NotificationProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol NotificationViewProtocol: AnyObject {
    var presenter: NotificationPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol NotificationPresenterProtocol: AnyObject {
    var view: NotificationViewProtocol? { get set }
    var interactor: NotificationInteractorInputProtocol? { get set }
    var router: NotificationRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func posterConfigure(cell: NotificationPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
}

protocol NotificationRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: NotificationViewProtocol?, id: Int)
    func navigateToSeriesDetails(from view: NotificationViewProtocol?, id: Int)
}

protocol NotificationInteractorInputProtocol {
    var presenter: NotificationInteractorOutputProtocol? { get set }
    func getPosters()
}

protocol NotificationInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: [Notification])
    func postersFetchingFailed(withError error: Error)
}

protocol NotificationPosterCellView {
    func configure(viewModel: NotificationPosterViewModel)
}

