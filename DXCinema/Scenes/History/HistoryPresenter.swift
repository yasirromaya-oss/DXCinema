//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class HistoryPresenter: HistoryPresenterProtocol, HistoryInteractorOutputProtocol{
    
    weak var view: HistoryViewProtocol?
    var interactor: HistoryInteractorInputProtocol?
    var router: HistoryRouterProtocol?
    
    private var ids = [Int]()
    private var results = [Datum]()
    
    var numberOfPoster: Int {
        return results.count
    }
    
    init(view: HistoryViewProtocol, interactor: HistoryInteractorInputProtocol, router: HistoryRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        ids.removeAll()
        results.removeAll()
        
        getIds()
        
        if ids.isEmpty {
            view?.reloadData()
        }else{
            view?.showLoadingIndicator()
            interactor?.getPosters(ids: ids)
        }
    }
    
    func getIds(){
        if isIQ {
            let item = HistoryRealmModel()
            let items = DBManager.sharedInstance.getDataFromDB(item: item)
            for item in items {
                ids.append(item.id)
            }
        }else{
            let item = HistoryFakeRealmModel()
            let items = DBManager.sharedInstance.getDataFromDB(item: item)
            for item in items {
                ids.append(item.id)
            }
        }
    }
    
    
    func postersFetchedSuccessfully(results: [Datum]) {
        self.results = results
        
        view?.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.view?.hideLoadingIndicator()
        }
        
    }
    
    func postersFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func posterConfigure(cell: HistoryPosterCellView, indexPath: IndexPath) {
        if numberOfPoster > 0 {
            let item = results[indexPath.row]
            let viewModel = HistoryPosterViewModel(isFav: true, datum: item)
            cell.configure(viewModel: viewModel)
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
