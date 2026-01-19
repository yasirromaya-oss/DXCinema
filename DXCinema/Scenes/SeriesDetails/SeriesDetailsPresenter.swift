//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsPresenter: SeriesDetailsPresenterProtocol, SeriesDetailsInteractorOutputProtocol{
    weak var view: SeriesDetailsViewProtocol?
    var interactor: SeriesDetailsInteractorInputProtocol?
    var router: SeriesDetailsRouterProtocol?
    
    private var seriesID = 0
    private var series:Series?
    private var seasons = [Season]()
    private var episodes = [Episode]()
    private var singleEpisode:SingleEpisode?
    private var related = [Result]()
    private var selectedSeasonIndex = 0
    private var selectedEpisodeIndex = 0
    private var selectedQualityIndex = 0
    private var isDownload = false
    
    
    var numberOfSeasons: Int {
        return seasons.count
    }
    
    var numberOfEpisodes: Int {
        return episodes.count
    }
    
    var numberOfActors: Int{
        return series?.actors?.count ?? 0
    }
    
    var numberOfRelated: Int{
        return related.count
    }
    
    
    init(view: SeriesDetailsViewProtocol, interactor: SeriesDetailsInteractorInputProtocol, router: SeriesDetailsRouterProtocol, id:Int) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.seriesID = id
    }
    
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        interactor?.getSeries(id: seriesID)
    }
    
    func reloadData() {
        view?.reloadData()
    }
    
    func seriesFetchedSuccessfully(item: Series) {
        series = item
        interactor?.getRelated(id: series?.postID ?? 0)
        interactor?.getSeasons(id: seriesID)
    }
    
    func seriesFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func seasonsFetchedSuccessfully(item: [Season]) {
        seasons = item
        interactor?.getEpisodes(id: seasons[selectedSeasonIndex].id ?? 0)
    }
    
    func seasonsFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func episodesFetchedSuccessfully(item: [Episode]) {
        episodes = item
        view?.hideLoadingIndicator()
        view?.reloadData()
    }
    
    func episodesFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func singleEpisodeFetchedSuccessfully(item: SingleEpisode) {
        singleEpisode = item
    }
    
    func singleEpisodeFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func relatedFetchedSuccessfully(items: [Result]) {
        related = items
        
        if !episodes.isEmpty{
            view?.reloadData()
        }
    }
    
    func relatedFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func viewPostedSuccessfully(item: String) {
        
    }
    
    func viewPostingFailed(withError error: Error) {
        
    }
    
    func headerConfigure(cell: SeriesDetailsHeaderCellView) {
        if let datum = series {
            let model = SeriesDetailsHeaderViewModel(presenter: self, series: datum, cover: seasons[selectedSeasonIndex].cover)
            cell.configure(viewModel: model)
        }
    }
    
    func seriesChildsConfigure(cell: SeriesDetailsChildsCellView) {
        let model = SeriesDetailsChildsViewModel(presenter: self)
        cell.configure(viewModel: model)
    }
    
    func propertiesConfigure(cell: SeriesDetailsPropertiesCellView) {
        if let datum = series {
            let model = SeriesDetailsPropertiesViewModel(presenter: self, series: datum)
            cell.configure(viewModel: model)
        }
    }
    
    func relatedConfigure(cell: SeriesDetailsRelatedCellView) {
        let model = SeriesDetailsRelatedViewModel(presenter: self)
        cell.configure(viewModel: model)
    }
    
    func seasonsConfigure(cell: SeriesDetailsSeasonsCellView, indexPath: IndexPath) {
        let item = seasons[indexPath.row]
        let model = SeriesDetailsSeasonsViewModel(presenter: self, name: item.title ?? "", isSelected: selectedSeasonIndex == indexPath.row ? true : false)
        cell.configure(viewModel: model)

    }
    
    func episodesConfigure(cell: SeriesDetailsEpisodesCellView, indexPath: IndexPath) {
        let item = episodes[indexPath.row]
        let model = SeriesDetailsEpisodesViewModel(presenter: self, indexPath: indexPath, name: item.title ?? "", image: series?.poster ?? "", runtime: item.runtime ?? 0, isSelected: selectedEpisodeIndex == indexPath.row ? true : false)
        cell.configure(viewModel: model)
    }

    func actorsConfigure(cell: SeriesDetailsActorsCellView, indexPath: IndexPath) {
        if let item = series?.actors?[indexPath.row] {
            let model = SeriesDetailsActorsViewModel(presenter: self, name: item.name ?? "N/A", image: item.image ?? "")
            cell.configure(viewModel: model)
        }
    }
    
    func relatedChildConfigure(cell: SeriesDetailsRelatedChildCellView, indexPath: IndexPath) {
        if numberOfRelated > 0 {
            let item = related[indexPath.row]
            
            if isIQ {
                let realmItem = FavoriteRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SeriesDetailsRelatedChildViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SeriesDetailsRelatedChildViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }else{
                let realmItem = FavoriteFakeRealmModel()
                if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                    let viewModel = SeriesDetailsRelatedChildViewModel(isFav: true, datum: item)
                    cell.configure(viewModel: viewModel)
                }else{
                    let viewModel = SeriesDetailsRelatedChildViewModel(isFav: false, datum: item)
                    cell.configure(viewModel: viewModel)
                }
            }
            
        }
    }
    
    
    
    func trailerButtonDidClicked() {
        interactor?.showTrailer(id: seasons[selectedSeasonIndex].trailer ?? "")
    }
    
    func downloadButtonDidClicked(indexPath: IndexPath) {
        selectedEpisodeIndex = indexPath.row
        let episode = episodes[indexPath.row]
        guard let videos = episode.videos else {return}
        view?.showDownloadDialog(videos: videos, subtitles: episode.subtitles, selectedQualityIndex: selectedQualityIndex)
    }
    
    func startDownload(_ qualityIndex: Int, _ isSubtitle: Bool){
        selectedQualityIndex = qualityIndex
        let episode = episodes[selectedEpisodeIndex]
        interactor?.startDownloading(item: series!,singleEpisode: episode, qualityIndex, isSubtitle)
    }
    
    
    func playerModelBuildSuccessfully(model:DXPlayerModel) {
        router?.navigateToDXPlayer(from: view, model: model)
    }
    
    func seasonCellDidClicked(indexPath: IndexPath) {
        selectedSeasonIndex = indexPath.row
        interactor?.getEpisodes(id: seasons[selectedSeasonIndex].id ?? 0)
        
        //check
        view?.reloadData()
    }
    
    func episodeCellDidClicked(indexPath: IndexPath) {
        selectedEpisodeIndex = indexPath.row
        interactor?.saveHistory(id: series?.postID ?? 0)
        
        if isIQ {
            if let posterData = series {
                
                // Save new index
                let selectedAssetIndexKey = DXCacheManager.shared.buildKey(type: DXCacheManager.shared.selectedAssetIndex, id: posterData.postID ?? 0)
                DXCacheManager.shared.saveIndex(value: selectedEpisodeIndex, key: selectedAssetIndexKey)
                
                interactor?.buildPlayerModel(posterData: posterData, episodes: episodes)
            }
        }else{
            if let videoUrl = URL(string: singleEpisode?.videos?[0].url ?? "") {
                router?.navigateToAVPlayer(from: view, video: videoUrl)
            }
        }
    }
    
    func actorsCellDidClicked(indexPath: IndexPath) {
        print("Actor clicked")
    }
    
    func relatedChildCellDidClicked(indexPath: IndexPath) {
        seriesID = related[indexPath.row].id ?? 0
        view?.showLoadingIndicator()
        interactor?.getSeries(id: seriesID)
        view?.scrollToTop()
    }
    
    
}
