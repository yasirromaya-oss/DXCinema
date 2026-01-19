//
//  HistoryProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol HistoryViewProtocol: AnyObject {
    var presenter: HistoryPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol HistoryPresenterProtocol: AnyObject {
    var view: HistoryViewProtocol? { get set }
    var interactor: HistoryInteractorInputProtocol? { get set }
    var router: HistoryRouterProtocol? { get set }
    
    var numberOfPoster: Int { get }
    
    func viewDidLoad()
    func posterConfigure(cell: HistoryPosterCellView, indexPath: IndexPath)
    func posterCellDidClicked(indexPath: IndexPath)
    
    
}

protocol HistoryRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: HistoryViewProtocol?, id: Int)
    func navigateToSeriesDetails(from view: HistoryViewProtocol?, id: Int)
}

protocol HistoryInteractorInputProtocol {
    var presenter: HistoryInteractorOutputProtocol? { get set }
    func getPosters(ids: [Int])
}

protocol HistoryInteractorOutputProtocol: AnyObject {
    func postersFetchedSuccessfully(results: [Datum])
    func postersFetchingFailed(withError error: Error)
}

protocol HistoryPosterCellView {
    func configure(viewModel: HistoryPosterViewModel)
}

