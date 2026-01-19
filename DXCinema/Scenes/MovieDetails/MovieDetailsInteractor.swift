//
//  MovieDetailsInteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class MovieDetailsInteractor: MovieDetailsInteractorInputProtocol {
    
    weak var presenter: MovieDetailsInteractorOutputProtocol?
    
    private let movieWorker = MovieDetailsWorker()
    private let relatedWorker = MovieDetailsRelatedWorker()
    private let viewWorker = MovieDetailsViewWorker()
    private let showTrailer = MovieDetailsShowTrailer()
    private let saveHistoryWorker = MovieDetailsSaveHistoryWorker()
    private let playerModelWorker = MovieDetailsPlayerModelWorker()
    private let downloadWorker = MovieDetailsDownloadWorker()
    
    
    func getMovie(id:Int) {
        movieWorker.getMovie(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let movie = output.movie {
                    self.presenter?.movieFetchedSuccessfully(item: movie)
                }
            case .failure(let error):
                self.presenter?.movieFetchingFailed(withError: error)
            }
        }
    }
    
    func getRelated(id:Int) {
        relatedWorker.getRelated(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.result {
                    self.presenter?.relatedFetchedSuccessfully(items: result)
                }
            case .failure(let error):
                self.presenter?.relatedFetchingFailed(withError: error)
            }
        }
    }
    
    func postView(id:Int) {
        viewWorker.postView(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let msg = output.msg {
                    self.presenter?.viewPostedSuccessfully(item: msg)
                }
            case .failure(let error):
                self.presenter?.viewPostingFailed(withError: error)
            }
        }
    }
    
    func showTrailer(id:String) {
        showTrailer.showTrailer(id: id)
    }
    
    func saveHistory(id:Int) {
        saveHistoryWorker.saveHistory(id)
    }
    
    func buildPlayerModel(movie:Movie) {
        if let model = playerModelWorker.buildModel(postData: movie){
            presenter?.playerModelBuildSuccessfully(model: model)
        }
    }
    
    func startDownloading(item:Movie, _ qualityIndex: Int,_ isSubtitle: Bool) {
        downloadWorker.startDownloading(item: item, qualityIndex, isSubtitle)
    }
    
}
