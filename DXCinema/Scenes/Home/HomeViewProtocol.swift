//
//  HomeProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol HomeViewProtocol: AnyObject {
    var presenter: HomePresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol HomePresenterProtocol: AnyObject {
    var view: HomeViewProtocol? { get set }
    var interactor: HomeInteractorInputProtocol? { get set }
    var router: HomeRouterProtocol? { get set }
    
    func viewDidLoad()

    var numberOfSlider: Int { get }
    var numberOfCollection: Int { get }
    
    func scrollingEnds() -> Bool
    
    func sliderConfigure(cell: HomeSliderCellView, indexPath: IndexPath)
    func collectionConfigure(cell: HomeCollectionCellView, indexPath: IndexPath)
    
    func sliderCellDidClicked(index: Int)
    func collectionCellDidClicked(rowIndexPath: IndexPath, itemIndexPath: IndexPath)
    
}

protocol HomeRouterProtocol: AnyObject {
    func navigateToMovieDetails(from view: HomeViewProtocol?, id: Int)
    func navigateToSeriesDetails(from view: HomeViewProtocol?, id: Int)
    func connectToSearch(from view: HomeViewProtocol?)
}

protocol HomeInteractorInputProtocol {
    var presenter: HomeInteractorOutputProtocol? { get set }
    func getSlider()
    func getCollection(page:Int)
}

protocol HomeInteractorOutputProtocol: AnyObject {
    
    func sliderFetchedSuccessfully(items: [Slider])
    func sliderFetchingFailed(withError error: Error)
    
    func collectionFetchedSuccessfully(items: Collections)
    func collectionFetchingFailed(withError error: Error)
    
}

protocol HomeSliderCellView {
    var presenter: HomePresenterProtocol? { get set }
    func configure(viewModel: HomeSliderViewModel)
}

protocol HomeCollectionCellView {
    var presenter: HomePresenterProtocol? { get set }
    func configure(viewModel: HomeCollectionViewModel)
}

protocol HomePosterCellView {
    func configure(viewModel: HomePosterViewModel)
}

