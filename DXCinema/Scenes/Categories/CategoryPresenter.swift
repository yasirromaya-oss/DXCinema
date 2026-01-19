//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class CategoryPresenter: CategoryPresenterProtocol, CategoryInteractorOutputProtocol{
    
    weak var view: CategoryViewProtocol?
    var interactor: CategoryInteractorInputProtocol?
    var router: CategoryRouterProtocol?
    private var genre = [Property]()
    private var countries = [Property]()
    
    var genreSelectedPosition = 0
    var countrySelectedPosition = -1
    
    var propertyType = [String]()
    var propertyID = [Int]()
    
    var numberOfGenre: Int {
        return genre.count
    }
    
    var numberOfCountries: Int {
        return countries.count
    }
    
    
    
    init(view: CategoryViewProtocol, interactor: CategoryInteractorInputProtocol, router: CategoryRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if genre.count > 0 {
            genre.removeAll()
        }
        
        if countries.count > 0 {
            countries.removeAll()
        }
        
        interactor?.getGenre()
        interactor?.getCountries()
    }
    
    
    func genreFetchedSuccessfully(results: [Property]) {
        self.genre = results
        view?.reloadData()
    }
    
    func genreFetchingFailed(withError error: Error) {
        
    }
    
    func countriesFetchedSuccessfully(results: [Property]) {
        self.countries = results
        
        view?.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.view?.hideLoadingIndicator()
        }
        
    }
    
    func countriesFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    
    func headerConfigure(cell: CategoryHeaderCellView, indexPath: IndexPath) {
        if numberOfGenre > 0 {
            let viewModel = CategoryHeaderViewModel(presenter: self)
            cell.configure(viewModel: viewModel)
        }
    }
    
    
    func genreConfigure(cell: CategoryGenreCellView, indexPath: IndexPath) {
        if numberOfGenre > 0 {
            let item = genre[indexPath.row]
            let viewModel = CategoryGenreViewModel(title: item.name ?? "", isSelected: indexPath.row == genreSelectedPosition ? true : false)
            cell.configure(viewModel: viewModel)
        }
    }
    
    
    func countriesConfigure(cell: CategoryCountriesCellView, indexPath: IndexPath) {
        if numberOfCountries > 0 {
            let item = countries[indexPath.row]
            let viewModel = CategoryCountriesViewModel(datum: item)
            cell.configure(viewModel: viewModel)
        }
    }
    
    func genreCellDidClicked(indexPath: IndexPath) {
        genreSelectedPosition = indexPath.row
        view?.reloadData()
    }
    
    func countriesCellDidClicked(indexPath: IndexPath) {
        countrySelectedPosition = indexPath.row
        categoryResult()
    }
    
    private func categoryResult() {
        
        propertyType.removeAll()
        propertyID.removeAll()
        
        propertyType.append("genres")
        propertyID.append(genre[genreSelectedPosition].id ?? 0)
        
        propertyType.append("countries")
        propertyID.append(countries[countrySelectedPosition].id ?? 0)
        
        router?.navigateToCategoryDetails(from: view, propertyType: propertyType, propertyID: propertyID)
    }
    
    
    
}
