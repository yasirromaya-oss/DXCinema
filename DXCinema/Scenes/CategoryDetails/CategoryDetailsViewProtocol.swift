//
//  CategoryDetailsProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol CategoryDetailsViewProtocol: AnyObject {
    var presenter: CategoryDetailsPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol CategoryDetailsPresenterProtocol: AnyObject {
    var view: CategoryDetailsViewProtocol? { get set }
    var interactor: CategoryDetailsInteractorInputProtocol? { get set }
    var router: CategoryDetailsRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func typeValueChanged(type: String)
    func scrollingEnds() -> Bool
    func posterConfigure(cell: CategoryDetailsPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
}

protocol CategoryDetailsRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: CategoryDetailsViewProtocol?, id: Int)
    func navigateToSeriesDetails(from view: CategoryDetailsViewProtocol?, id: Int)
}

protocol CategoryDetailsInteractorInputProtocol {
    var presenter: CategoryDetailsInteractorOutputProtocol? { get set }
    func getPosters(page: Int, type: String, propertyType: [String], propertyID: [Int], sortType: String, sortBy: String)
}

protocol CategoryDetailsInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: Results)
    func postersFetchingFailed(withError error: Error)
}

protocol CategoryDetailsPosterCellView {
    func configure(viewModel: CategoryDetailsPosterViewModel)
}

