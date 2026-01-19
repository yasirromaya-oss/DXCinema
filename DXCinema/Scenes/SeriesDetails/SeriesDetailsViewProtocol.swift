//
//  SeriesDetailsProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol SeriesDetailsViewProtocol: AnyObject {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func showDownloadDialog(videos: [Video], subtitles: [Subtitle]?, selectedQualityIndex: Int)
    func reloadData()
    func scrollToTop()
}

protocol SeriesDetailsPresenterProtocol: AnyObject {
    var view: SeriesDetailsViewProtocol? { get set }
    var interactor: SeriesDetailsInteractorInputProtocol? { get set }
    var router: SeriesDetailsRouterProtocol? { get set }
    
    func viewDidLoad()
    func reloadData()
    
    var numberOfSeasons: Int { get }
    var numberOfEpisodes: Int { get }
    var numberOfActors: Int { get }
    var numberOfRelated: Int { get }
    
    func headerConfigure(cell: SeriesDetailsHeaderCellView)
    func seriesChildsConfigure(cell: SeriesDetailsChildsCellView)
    func propertiesConfigure(cell: SeriesDetailsPropertiesCellView)
    func relatedConfigure(cell: SeriesDetailsRelatedCellView)
    
    func seasonsConfigure(cell: SeriesDetailsSeasonsCellView, indexPath: IndexPath)
    func episodesConfigure(cell: SeriesDetailsEpisodesCellView, indexPath: IndexPath)
    func actorsConfigure(cell: SeriesDetailsActorsCellView, indexPath: IndexPath)
    func relatedChildConfigure(cell: SeriesDetailsRelatedChildCellView, indexPath: IndexPath)
    
    func trailerButtonDidClicked()
    func downloadButtonDidClicked(indexPath: IndexPath)
    
    func seasonCellDidClicked(indexPath: IndexPath)
    func episodeCellDidClicked(indexPath: IndexPath)
    func actorsCellDidClicked(indexPath: IndexPath)
    func relatedChildCellDidClicked(indexPath: IndexPath)
    
    func startDownload(_ qualityIndex: Int, _ isSubtitle: Bool)

}

protocol SeriesDetailsRouterProtocol: AnyObject {
    func navigateToDXPlayer(from view: SeriesDetailsViewProtocol?, model: DXPlayerModel)
    func navigateToAVPlayer(from view: SeriesDetailsViewProtocol?, video: URL)
}

protocol SeriesDetailsInteractorInputProtocol {
    var presenter: SeriesDetailsInteractorOutputProtocol? { get set }
    func getSeries(id:Int)
    func getSeasons(id:Int)
    func getEpisodes(id:Int)
    func getSingleEpisodes(seasonsId:Int, episodeId:Int)
    func getRelated(id:Int)
    func postView(id:Int)
    func showTrailer(id:String)
    func saveHistory(id:Int)
    func buildPlayerModel(posterData: Series, episodes: [Episode])
    func startDownloading(item:Series, singleEpisode:Episode, _ qualityIndex: Int,_ isSubtitle: Bool)
}

protocol SeriesDetailsInteractorOutputProtocol: AnyObject {
    
    func seriesFetchedSuccessfully(item: Series)
    func seriesFetchingFailed(withError error: Error)
    
    func seasonsFetchedSuccessfully(item: [Season])
    func seasonsFetchingFailed(withError error: Error)
    
    func episodesFetchedSuccessfully(item: [Episode])
    func episodesFetchingFailed(withError error: Error)
    
    func singleEpisodeFetchedSuccessfully(item: SingleEpisode)
    func singleEpisodeFetchingFailed(withError error: Error)
    
    func relatedFetchedSuccessfully(items: [Result])
    func relatedFetchingFailed(withError error: Error)
    
    func viewPostedSuccessfully(item: String)
    func viewPostingFailed(withError error: Error)
   
    func playerModelBuildSuccessfully(model:DXPlayerModel)
}

protocol SeriesDetailsHeaderCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsHeaderViewModel)
}

protocol SeriesDetailsChildsCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsChildsViewModel)
}


protocol SeriesDetailsPropertiesCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsPropertiesViewModel)
}

protocol SeriesDetailsRelatedCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsRelatedViewModel)
}

protocol SeriesDetailsSeasonsCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsSeasonsViewModel)
}

protocol SeriesDetailsEpisodesCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsEpisodesViewModel)
}

protocol SeriesDetailsActorsCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsActorsViewModel)
}

protocol SeriesDetailsRelatedChildCellView {
    var presenter: SeriesDetailsPresenterProtocol? { get set }
    func configure(viewModel: SeriesDetailsRelatedChildViewModel)
}
