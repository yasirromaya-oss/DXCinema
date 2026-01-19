//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class NotificationPresenter: NotificationPresenterProtocol, NotificationInteractorOutputProtocol{
    
    weak var view: NotificationViewProtocol?
    var interactor: NotificationInteractorInputProtocol?
    var router: NotificationRouterProtocol?
    
    private var results = [Notification]()
    
    var numberOfPoster: Int {
        return results.count
    }
    
    init(view: NotificationViewProtocol, interactor: NotificationInteractorInputProtocol, router: NotificationRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if results.count > 0 {
            results.removeAll()
        }
        
        interactor?.getPosters()
    }
    
    
    
    func postersFetchedSuccessfully(results: [Notification]) {
        self.results = results
        
        view?.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.view?.hideLoadingIndicator()
        }
        
    }
    
    func postersFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    
    func posterConfigure(cell: NotificationPosterCellView, indexPath: IndexPath) {
        if numberOfPoster > 0 {
            let item = results[indexPath.row]
            let viewModel = NotificationPosterViewModel(title: item.title, image: item.image, body: item.body)
            cell.configure(viewModel: viewModel)
        }
    }
    
    func posterCellDidClicked(indexPath: IndexPath) {
        let item = results[indexPath.row]
        if item.modelType == postType.movies {
            router?.navigateToMovieDetails(from: view, id: item.modelID ?? 0)
        }else{
            router?.navigateToSeriesDetails(from: view, id: item.modelID ?? 0)
        }
    }
    
}
