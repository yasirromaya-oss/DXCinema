//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class SearchPresenter: SearchPresenterProtocol, SearchInteractorOutputProtocol{
    
    weak var view: SearchViewProtocol?
    var interactor: SearchInteractorInputProtocol?
    var router: SearchRouterProtocol?
    var homeView:HomeTableViewController?
    private var currentPage = 1
    private var hasMorePages = false
    private var type:String?
    private var searchText:String?
    
    private var results = [Datum]()
    
    var numberOfPoster: Int {
        return results.count
    }
    
    init(view: SearchViewProtocol, interactor: SearchInteractorInputProtocol, router: SearchRouterProtocol, homeView:HomeTableViewController) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.homeView = homeView
    }
    
    func postersFetchedSuccessfully(results: Results) {
        
        if let data = results.data {
            self.results.append(contentsOf: data)
        }
        
        currentPage = results.currentPage ?? 1
        hasMorePages = results.hasMorePages ?? true
        
        if self.results.isEmpty {
            view?.showMessage(title: searchText ?? "")
        }else{
            view?.reloadData()
            view?.hideLoadingIndicator()
        }
    }
    
    func postersFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func posterConfigure(cell: SearchPosterCellView, indexPath: IndexPath) {
        if numberOfPoster > 0 {
            let item = results[indexPath.row]
            
            if isIQ {
                let realmItem = FavoriteRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SearchPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SearchPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }else{
                let realmItem = FavoriteFakeRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SearchPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SearchPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }
            
        }
    }
    
    
    
    func posterCellDidClicked(indexPath: IndexPath) {
        let item = results[indexPath.row]
        if item.type == postType.movies {
            router?.navigateToMovieDetails(from: homeView!, id: item.id ?? 0)
        }else{
            router?.navigateToSeriesDetails(from: homeView!, id: item.id ?? 0)
        }
    }
    
    func globalSearch(name: String) {
        currentPage = 1
        hasMorePages = false
        results.removeAll()
        
        print("globalSearch")
        searchText = name
        self.type = nil
        
        view?.showLoadingIndicator()
        
        interactor?.getPosters(page: currentPage, type: type ?? "", title: name)
    }
    
    func search(name: String, type: String) {
        currentPage = 1
        hasMorePages = false
        results.removeAll()
        
        
        print("search")
        searchText = name
        self.type = type
        
        view?.showLoadingIndicator()
        
        interactor?.getPosters(page: currentPage, type: self.type ?? "", title: name)
        
    }
    
    func filter(type: String) {
        
        print("filter")
        currentPage = 1
        hasMorePages = false
        results.removeAll()
        
        self.type = type
        
        view?.showLoadingIndicator()
        
        interactor?.getPosters(page: currentPage, type: type, title: searchText ?? "")
    }
    
    func reload() {
        
        currentPage = 1
        hasMorePages = false
        results.removeAll()
        
        interactor?.getPosters(page: currentPage, type: type ?? "", title: searchText ?? "")
    }
    
    func clean() {
        
        currentPage = 1
        hasMorePages = false
        results.removeAll()
        
        view?.reloadData()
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
        interactor?.getPosters(page: currentPage, type: type ?? "", title: searchText ?? "")
    }
    
    
}
