//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class SeriesPresenter: SeriesPresenterProtocol, SeriesInteractorOutputProtocol{
    
    weak var view: SeriesViewProtocol?
    var interactor: SeriesInteractorInputProtocol?
    var router: SeriesRouterProtocol?
    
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
    
    init(view: SeriesViewProtocol, interactor: SeriesInteractorInputProtocol, router: SeriesRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if results.count > 0 {
            currentPage = 1
            hasMorePages = false
            results.removeAll()
        }
        
        interactor?.getPosters(page: 1, type: "series", propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
        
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
        interactor?.getPosters(page: currentPage, type: "series", propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
    }
    
    
    func posterConfigure(cell: SeriesPosterCellView, indexPath: IndexPath) {
        if numberOfPoster > 0 {
            let item = results[indexPath.row]
            
            if isIQ {
                let realmItem = FavoriteRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SeriesPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SeriesPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }else{
                let realmItem = FavoriteFakeRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SeriesPosterViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SeriesPosterViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }
            
        }
    }
    
    func showFilter(sender: UIBarButtonItem) {
        router?.presentFilter(from: view, sender: sender)
    }
    
    func filter(filterModel: FilterModel) {
        view?.showLoadingIndicator()
        
        if results.count > 0 {
            currentPage = 1
            hasMorePages = false
            results.removeAll()
        }
        
        self.type = filterModel.type
        self.propertyType = filterModel.propertyType
        self.propertyID = filterModel.propertyID
        self.sortType = filterModel.sortType
        self.sortBy = filterModel.sortBy
        
        interactor?.getPosters(page: 1, type: "series", propertyType: propertyType ?? [], propertyID: propertyID ?? [], sortType: sortType ?? "", sortBy: sortBy ?? "")
    }
    
    
    func posterCellDidClicked(indexPath: IndexPath) {
        let item = results[indexPath.row]
        if item.type == postType.series {
            router?.navigateToSeriesDetails(from: view, id: item.id ?? 0)
        }
    }
    
}
