//
//  SearchProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol SearchViewProtocol: AnyObject {
    var presenter: SearchPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func showMessage(title:String)
    func reloadData()
}

protocol SearchPresenterProtocol: AnyObject {
    var view: SearchViewProtocol? { get set }
    var interactor: SearchInteractorInputProtocol? { get set }
    var router: SearchRouterProtocol? { get set }
    
     var numberOfPoster: Int { get }

    func globalSearch(name:String)
    func search(name:String, type:String)
    func filter(type:String)
    func reload()
    func clean()
    func scrollingEnds() -> Bool
    func posterConfigure(cell: SearchPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
}

protocol SearchRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: HomeTableViewController, id: Int)
    func navigateToSeriesDetails(from view: HomeTableViewController, id: Int)
}

protocol SearchInteractorInputProtocol {
    var presenter: SearchInteractorOutputProtocol? { get set }
    func getPosters(page: Int, type: String, title: String)
}

protocol SearchInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: Results)
    func postersFetchingFailed(withError error: Error)
}

protocol SearchPosterCellView {
    func configure(viewModel: SearchPosterViewModel)
}

