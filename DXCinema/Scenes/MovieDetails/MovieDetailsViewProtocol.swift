//
//  MovieDetailsProtocol.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol MovieDetailsViewProtocol: AnyObject {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func showDownloadDialog(videos: [Video], subtitles: [Subtitle]?, selectedQualityIndex: Int)
    func reloadData()
    func scrollToTop()
}

protocol MovieDetailsPresenterProtocol: AnyObject {
    var view: MovieDetailsViewProtocol? { get set }
    var interactor: MovieDetailsInteractorInputProtocol? { get set }
    var router: MovieDetailsRouterProtocol? { get set }
    
    func viewDidLoad()
    func reloadData()
    
    var numberOfActors: Int { get }
    var numberOfRelated: Int { get }
    
    func headerConfigure(cell: MovieDetailsHeaderCellView)
    func propertiesConfigure(cell: MovieDetailsPropertiesCellView)
    func relatedConfigure(cell: MovieDetailsRelatedCellView)
    func actorsConfigure(cell: MovieDetailsActorsCellView, indexPath: IndexPath)
    func relatedChildConfigure(cell: MovieDetailsRelatedChildCellView, indexPath: IndexPath)
    
    func playButtonDidClicked()
    func trailerButtonDidClicked()
    func downloadButtonDidClicked()
    
    func actorsCellDidClicked(indexPath: IndexPath)
    func relatedChildCellDidClicked(indexPath: IndexPath)
    
    func startDownload(_ qualityIndex: Int, _ isSubtitle: Bool)

}

protocol MovieDetailsRouterProtocol: AnyObject {
    func navigateToDXPlayer(from view: MovieDetailsViewProtocol?, model: DXPlayerModel)
    func navigateToAVPlayer(from view: MovieDetailsViewProtocol?, video: URL)
}

protocol MovieDetailsInteractorInputProtocol {
    var presenter: MovieDetailsInteractorOutputProtocol? { get set }
    func getMovie(id:Int)
    func getRelated(id:Int)
    func postView(id:Int)
    func showTrailer(id:String)
    func saveHistory(id:Int)
    func buildPlayerModel(movie:Movie)
    func startDownloading(item:Movie, _ qualityIndex: Int,_ isSubtitle: Bool)
}

protocol MovieDetailsInteractorOutputProtocol: AnyObject {
    
    func movieFetchedSuccessfully(item: Movie)
    func movieFetchingFailed(withError error: Error)
    
    func relatedFetchedSuccessfully(items: [Result])
    func relatedFetchingFailed(withError error: Error)
    
    func viewPostedSuccessfully(item: String)
    func viewPostingFailed(withError error: Error)
   
    func playerModelBuildSuccessfully(model:DXPlayerModel)
}

protocol MovieDetailsHeaderCellView {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func configure(viewModel: MovieDetailsHeaderViewModel)
}

protocol MovieDetailsPropertiesCellView {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func configure(viewModel: MovieDetailsPropertiesViewModel)
}

protocol MovieDetailsRelatedCellView {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func configure(viewModel: MovieDetailsRelatedViewModel)
}

protocol MovieDetailsActorsCellView {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func configure(viewModel: MovieDetailsActorsViewModel)
}

protocol MovieDetailsRelatedChildCellView {
    var presenter: MovieDetailsPresenterProtocol? { get set }
    func configure(viewModel: MovieDetailsRelatedChildViewModel)
}
