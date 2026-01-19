//
//  SeriesDetailsInteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsInteractor: SeriesDetailsInteractorInputProtocol {
    weak var presenter: SeriesDetailsInteractorOutputProtocol?
    
    private let seriesWorker = SeriesDetailsWorker()
    private let seasonsWorker = SeriesDetailsSeasonsWorker()
    private let episodesWorker = SeriesDetailsEpisodesWorker()
    private let singleEpisodeWorker = SeriesDetailsSingleEpisodeWorker()
    private let relatedWorker = SeriesDetailsRelatedWorker()
    private let viewWorker = SeriesDetailsViewWorker()
    private let showTrailer = SeriesDetailsShowTrailer()
    private let saveHistoryWorker = SeriesDetailsSaveHistoryWorker()
    private let playerModelWorker = SeriesDetailsPlayerModelWorker()
    private let downloadWorker = SeriesDetailsDownloadWorker()
    
    
    func getSeries(id:Int) {
        seriesWorker.getSeries(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let series = output.series {
                    self.presenter?.seriesFetchedSuccessfully(item: series)
                }
            case .failure(let error):
                self.presenter?.seriesFetchingFailed(withError: error)
            }
        }
    }
    
    func getSeasons(id: Int) {
        seasonsWorker.getSeasons(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let seasons = output.seasons {
                    self.presenter?.seasonsFetchedSuccessfully(item: seasons)
                }
            case .failure(let error):
                self.presenter?.seasonsFetchingFailed(withError: error)
            }
        }
    }
    
    func getEpisodes(id: Int) {
        episodesWorker.getEpisodes(id: id) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let episodes = output.episodes {
                    self.presenter?.episodesFetchedSuccessfully(item: episodes)
                }
            case .failure(let error):
                self.presenter?.episodesFetchingFailed(withError: error)
            }
        }
    }
    
    func getSingleEpisodes(seasonsId: Int, episodeId: Int) {
        singleEpisodeWorker.getEpisodes(seasonsId: seasonsId, episodeId: episodeId) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let episode = output.episode {
                    self.presenter?.singleEpisodeFetchedSuccessfully(item: episode)
                }
            case .failure(let error):
                self.presenter?.singleEpisodeFetchingFailed(withError: error)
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
    
    func buildPlayerModel(posterData: Series, episodes: [Episode]) {
        if let model = playerModelWorker.buildModel(posterData: posterData, episodes: episodes){
            presenter?.playerModelBuildSuccessfully(model: model)
        }
    }
    
    func startDownloading(item:Series,singleEpisode:Episode, _ qualityIndex: Int,_ isSubtitle: Bool) {
        downloadWorker.startDownloading(item: item, singleEpisode:singleEpisode, qualityIndex, isSubtitle)
    }
    
}
