//
//  FavoirteProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol FavoirteViewProtocol: AnyObject {
    var presenter: FavoirtePresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol FavoirtePresenterProtocol: AnyObject {
    var view: FavoirteViewProtocol? { get set }
    var interactor: FavoirteInteractorInputProtocol? { get set }
    var router: FavoirteRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func posterConfigure(cell: FavoirtePosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
    
}

protocol FavoirteRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: FavoirteViewProtocol?, id: Int)
    func navigateToSeriesDetails(from view: FavoirteViewProtocol?, id: Int)
}

protocol FavoirteInteractorInputProtocol {
    var presenter: FavoirteInteractorOutputProtocol? { get set }
    func getPosters(ids:[Int])
}

protocol FavoirteInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: [Datum])
    func postersFetchingFailed(withError error: Error)
}

protocol FavoirtePosterCellView {
    func configure(viewModel: FavoirtePosterViewModel)
}

