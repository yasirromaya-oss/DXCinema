//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class CategoryDetailsPresenter: CategoryDetailsPresenterProtocol, CategoryDetailsInteractorOutputProtocol{
    
    weak var view: CategoryDetailsViewProtocol?
    var interactor: CategoryDetailsInteractorInputProtocol?
    var router: CategoryDetailsRouterProtocol?
    
    private var currentPage = 1
    private var hasMorePages = false
    private var type:String?
    private var propertyType: [String]?
    private var propertyID: [Int]?
    private var sortType: String?
    private var sortBy: String?
    private var results = [Datum]()
    
    var numberOfPoster: Int {
        return results.count
    }
    
    init(view: CategoryDetailsViewProtocol, interactor: CategoryDetailsInteractorInputProtocol, router: CategoryDetailsRouterProtocol, propertyType: [String], propertyID: [Int]) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.propertyType = propertyType
        self.propertyID = propertyID
        self.type = "movies"
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if results.count > 0 {
            currentPage = 1
            hasMorePages = false
            results.removeAll()
        }
        
        interactor?.getPosters(page: 1, type: type ?? "movies", propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
    }
    
    func typeValueChanged(type: String) {
        self.type = type
        
        view?.showLoadingIndicator()
        
        if results.count > 0 {
            currentPage = 1
            hasMorePages = false
            results.removeAll()
        }
        
        interactor?.getPosters(page: 1, type: type, propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
    }
    
    
    func postersFetchedSuccessfully(results: Results) {
        if let data = results.data {
            self.results.append(contentsOf: data)
        }
        
        currentPage = results.currentPage ?? 1
        hasMorePages = results.hasMorePages ?? true
        
        view?.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.view?.hideLoadingIndicator()
        }
        
    }
    
    func postersFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func scrollingEnds() -> Bool {
        if hasMorePages {
            loadMore()
            return true
        }else{
            return false
        }
    }
    
    private func loadMore(){
        currentPage += 1
        interactor?.getPosters(page: currentPage, type: type ?? "movies", propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
    }
    
    
    func posterConfigure(cell: CategoryDetailsPosterCellView, indexPath: IndexPath) {
        if numberOfPoster > 0 {
            let item = results[indexPath.row]
            
            if isIQ {
                let realmItem = FavoriteRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = CategoryDetailsPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = CategoryDetailsPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }else{
                let realmItem = FavoriteFakeRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = CategoryDetailsPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = CategoryDetailsPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }
            
        }
    }
    
    func posterCellDidClicked(indexPath: IndexPath) {
        let item = results[indexPath.row]
        if item.type == postType.movies {
            router?.navigateToMovieDetails(from: view, id: item.id ?? 0)
        }else{
            router?.navigateToSeriesDetails(from: view, id: item.id ?? 0)
        }
    }
    
}
