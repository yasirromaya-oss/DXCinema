//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class HomePresenter: HomePresenterProtocol, HomeInteractorOutputProtocol{
    weak var view: HomeViewProtocol?
    
    var interactor: HomeInteractorInputProtocol?
    var router: HomeRouterProtocol?
    
    
    init(view: HomeViewProtocol, interactor: HomeInteractorInputProtocol, router: HomeRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    
    private var slider = [Slider]()
    private var datum = [CollectionsDatum]()
    private var currentPage = 1
    private var hasMorePages = false
    
    
    
    var numberOfSlider: Int {
        return slider.count
    }
    
    var numberOfCollection: Int {
        return datum.count
    }
    
    func viewDidLoad() {
        if slider.count > 0 {
            slider.removeAll()
        }
        
        if datum.count > 0 {
            datum.removeAll()
        }
        
        
        interactor?.getSlider()
        
        router?.connectToSearch(from: view)
        
    }
    
    func sliderFetchedSuccessfully(items: [Slider]) {
        self.slider = items
        interactor?.getCollection(page: 1)
    }
    
    func sliderFetchingFailed(withError error: Error) {
        interactor?.getCollection(page: 1)
    }
    
    
    
    func collectionFetchedSuccessfully(items: Collections) {
        if let data = items.data {
            self.datum.append(contentsOf: data)
        }
        
        self.hasMorePages = items.hasMorePages ?? false
        self.currentPage = items.currentPage ?? 1
        
        view?.reloadData()
        view?.hideLoadingIndicator()
    }
    
    func collectionFetchingFailed(withError error: Error) {
        // Error display removed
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
        interactor?.getCollection(page: currentPage)
    }
    
    
    func sliderConfigure(cell: HomeSliderCellView, indexPath: IndexPath) {
        if numberOfSlider > 0 {
            let viewModel = HomeSliderViewModel(presenter: self, slider: slider)
            cell.configure(viewModel: viewModel)
        }
    }
    
    
    func collectionConfigure(cell: HomeCollectionCellView, indexPath: IndexPath) {
        if numberOfCollection > 0 {
            let item = datum[indexPath.row - 1]
            let viewModel = HomeCollectionViewModel(presenter: self, rowIndexPath: indexPath, title: item.label ?? "", datum: item.posts)
            cell.configure(viewModel: viewModel)
        }
    }
    
    
    func sliderCellDidClicked(index: Int) {
        let item = slider[index]
        if item.type == postType.movies {
            router?.navigateToMovieDetails(from: view, id: slider[index].id ?? 0)
        }else{
            router?.navigateToSeriesDetails(from: view, id: slider[index].id ?? 0)
        }
    }
    
    func collectionCellDidClicked(rowIndexPath: IndexPath, itemIndexPath: IndexPath) {
        let item = datum[rowIndexPath.row - 1].posts?[itemIndexPath.row]
        if item?.type ?? ""  == postType.movies {
            router?.navigateToMovieDetails(from: view, id: datum[rowIndexPath.row - 1].posts?[itemIndexPath.row].id ?? 0)
        }else{
            router?.navigateToSeriesDetails(from: view, id: datum[rowIndexPath.row - 1].posts?[itemIndexPath.row].id ?? 0)
        }
    }
    
    
    
}
