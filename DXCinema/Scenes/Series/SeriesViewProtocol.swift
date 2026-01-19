//
//  SeriesProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol SeriesViewProtocol: AnyObject {
    var presenter: SeriesPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol SeriesPresenterProtocol: AnyObject {
    var view: SeriesViewProtocol? { get set }
    var interactor: SeriesInteractorInputProtocol? { get set }
    var router: SeriesRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func showFilter(sender: UIBarButtonItem)
    func filter(filterModel: FilterModel)
    func scrollingEnds() -> Bool
    func posterConfigure(cell: SeriesPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
    
}

protocol SeriesRouterProtocol: AnyObject {
    func navigateToSeriesDetails(from view: SeriesViewProtocol?, id: Int)
    func presentFilter(from view: SeriesViewProtocol?, sender: UIBarButtonItem)
}

protocol SeriesInteractorInputProtocol {
    var presenter: SeriesInteractorOutputProtocol? { get set }
    func getPosters(page: Int, type: String, propertyType: [String], propertyID: [Int], sortType: String, sortBy: String)
}

protocol SeriesInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: Results)
    func postersFetchingFailed(withError error: Error)
}

protocol SeriesPosterCellView {
    func configure(viewModel: SeriesPosterViewModel)
}

