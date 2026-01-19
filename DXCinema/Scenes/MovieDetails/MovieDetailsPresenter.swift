//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class MovieDetailsPresenter: MovieDetailsPresenterProtocol, MovieDetailsInteractorOutputProtocol{
    
    weak var view: MovieDetailsViewProtocol?
    var interactor: MovieDetailsInteractorInputProtocol?
    var router: MovieDetailsRouterProtocol?
    
    private var movieID = 0
    private var movie:Movie?
    private var related = [Result]()
    
    private var selectedQualityIndex = 0
    
    var numberOfActors: Int{
        return movie?.actors?.count ?? 0
    }
    
    var numberOfRelated: Int{
        return related.count
    }
    
    
    init(view: MovieDetailsViewProtocol, interactor: MovieDetailsInteractorInputProtocol, router: MovieDetailsRouterProtocol, id:Int) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.movieID = id
    }
    
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        interactor?.getMovie(id: movieID)
    }
    
    func reloadData() {
        view?.reloadData()
    }
    
    
    func movieFetchedSuccessfully(item: Movie) {
        movie = item
        interactor?.getRelated(id: item.postID ?? 0)
    }
    
    func movieFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func relatedFetchedSuccessfully(items: [Result]) {
        related = items
        view?.reloadData()
        view?.hideLoadingIndicator()
    }
    
    func relatedFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func viewPostedSuccessfully(item: String) {
        
    }
    
    func viewPostingFailed(withError error: Error) {
        
    }
    
    func headerConfigure(cell: MovieDetailsHeaderCellView) {
        if let datum = movie {
            let model = MovieDetailsHeaderViewModel(presenter: self, movie: datum)
            cell.configure(viewModel: model)
        }
    }
    
    func propertiesConfigure(cell: MovieDetailsPropertiesCellView) {
        if let datum = movie {
            let model = MovieDetailsPropertiesViewModel(presenter: self, movie: datum)
            cell.configure(viewModel: model)
        }
    }
    
    func relatedConfigure(cell: MovieDetailsRelatedCellView) {
        let model = MovieDetailsRelatedViewModel(presenter: self)
        cell.configure(viewModel: model)
    }
    
    func actorsConfigure(cell: MovieDetailsActorsCellView, indexPath: IndexPath) {
        if let item = movie?.actors?[indexPath.row] {
            let model = MovieDetailsActorsViewModel(presenter: self, name: item.name ?? "N/A", image: item.image ?? "")
            cell.configure(viewModel: model)
        }
    }
    
    func relatedChildConfigure(cell: MovieDetailsRelatedChildCellView, indexPath: IndexPath) {
        if numberOfRelated > 0 {
            let item = related[indexPath.row]
            
            if isIQ {
                let realmItem = FavoriteRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = MovieDetailsRelatedChildViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = MovieDetailsRelatedChildViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }else{
                let realmItem = FavoriteFakeRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = MovieDetailsRelatedChildViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = MovieDetailsRelatedChildViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }
            
        }
    }
    
    
   
    
    func trailerButtonDidClicked() {
        interactor?.showTrailer(id: movie?.trailer ?? "")
    }
    
    func downloadButtonDidClicked() {
        if let item = movie {
            guard let videos = item.videos else {return}
            view?.showDownloadDialog(videos: videos, subtitles: item.subtitles, selectedQualityIndex: selectedQualityIndex)
        }
        
    }
    
    func startDownload(_ qualityIndex: Int, _ isSubtitle: Bool){
        if let item = movie {
            selectedQualityIndex = qualityIndex
            interactor?.startDownloading(item: item, qualityIndex, isSubtitle)
        }
    }
    
    
    func playButtonDidClicked() {
        // save to history
        interactor?.saveHistory(id: movie?.postID ?? 0)
        
        if isIQ {
            if let item = movie {
                interactor?.buildPlayerModel(movie: item)
            }
        }else{
            if let videoUrl = URL(string: movie?.videos?[0].url ?? "") {
                router?.navigateToAVPlayer(from: view, video: videoUrl)
            }
        }
        
    }
    
    func playerModelBuildSuccessfully(model:DXPlayerModel) {
        router?.navigateToDXPlayer(from: view, model: model)
    }
    
    func actorsCellDidClicked(indexPath: IndexPath) {
        print("Actor clicked")
    }
    
    func relatedChildCellDidClicked(indexPath: IndexPath) {
        movieID = related[indexPath.row].id ?? 0
        view?.showLoadingIndicator()
        interactor?.getMovie(id: movieID)
        view?.scrollToTop()
    }
    
}
