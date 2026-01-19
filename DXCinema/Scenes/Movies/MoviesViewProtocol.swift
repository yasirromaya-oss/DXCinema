//
//  MoviesProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol MoviesViewProtocol: AnyObject {
    var presenter: MoviesPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol MoviesPresenterProtocol: AnyObject {
    var view: MoviesViewProtocol? { get set }
    var interactor: MoviesInteractorInputProtocol? { get set }
    var router: MoviesRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func showFilter(sender: UIBarButtonItem)
    func filter(filterModel: FilterModel)
    func scrollingEnds() -> Bool
    func posterConfigure(cell: MoviesPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
    
}

protocol MoviesRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: MoviesViewProtocol?, id: Int)
    func presentFilter(from view: MoviesViewProtocol?, sender: UIBarButtonItem)
}

protocol MoviesInteractorInputProtocol {
    var presenter: MoviesInteractorOutputProtocol? { get set }
    func getPosters(page: Int, type: String, propertyType: [String], propertyID: [Int], sortType: String, sortBy: String)
}

protocol MoviesInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: Results)
    func postersFetchingFailed(withError error: Error)
}

protocol MoviesPosterCellView {
    func configure(viewModel: MoviesPosterViewModel)
}

