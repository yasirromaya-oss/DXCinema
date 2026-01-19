//
//  CategoryProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol CategoryViewProtocol: AnyObject {
    var presenter: CategoryPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol CategoryPresenterProtocol: AnyObject {
    var view: CategoryViewProtocol? { get set }
    var interactor: CategoryInteractorInputProtocol? { get set }
    var router: CategoryRouterProtocol? { get set }
    
    var numberOfGenre: Int { get }
    var numberOfCountries: Int { get }
    
    func viewDidLoad()
    
    func headerConfigure(cell: CategoryHeaderCellView, indexPath: IndexPath)
    func genreConfigure(cell: CategoryGenreCellView, indexPath: IndexPath)
    func countriesConfigure(cell: CategoryCountriesCellView, indexPath: IndexPath)
    
    func genreCellDidClicked(indexPath: IndexPath)
    func countriesCellDidClicked(indexPath: IndexPath)
    
    
}

protocol CategoryRouterProtocol: AnyObject {
    func navigateToCategoryDetails(from view: CategoryViewProtocol?, propertyType: [String], propertyID: [Int])
}

protocol CategoryInteractorInputProtocol {
    var presenter: CategoryInteractorOutputProtocol? { get set }
    func getGenre()
    func getCountries()
}

protocol CategoryInteractorOutputProtocol: AnyObject {
    
    func genreFetchedSuccessfully(results: [Property])
    func genreFetchingFailed(withError error: Error)
    
    func countriesFetchedSuccessfully(results: [Property])
    func countriesFetchingFailed(withError error: Error)
}

protocol CategoryHeaderCellView {
    var presenter: CategoryPresenterProtocol? { get set }
    func configure(viewModel: CategoryHeaderViewModel)
}

protocol CategoryGenreCellView {
    func configure(viewModel: CategoryGenreViewModel)
}

protocol CategoryCountriesCellView {
    func configure(viewModel: CategoryCountriesViewModel)
}


