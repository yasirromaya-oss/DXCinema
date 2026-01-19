//
//  FilterInteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class FilterInteractor: FilterInteractorInputProtocol {
    
    weak var presenter: FilterInteractorOutputProtocol?
    
    private let genreWorker = GenreWorker()
    private let countriesWorker = CountriesWorker()
    private let productionsWorker = ProductionsWorker()
    private let writersWorker = WritersWorker()
    private let actorsWorker = ActorsWorker()
    private let directorsWorker = DirectorsWorker()
    
    private let sortWorker = SortWorker()
    
    
    
    func getGenre() {
        genreWorker.getGenre { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let genre = output.genres{
                    self.presenter?.genreFetchedSuccessfully(items: genre)
                }
            case .failure(let error):
                self.presenter?.genreFetchingFailed(withError: error)
            }
        }
    }
    
    func getCountries() {
        countriesWorker.getCountries { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let countries = output.countries {
                    self.presenter?.countriesFetchedSuccessfully(items: countries)
                }
            case .failure(let error):
                self.presenter?.countriesFetchingFailed(withError: error)
            }
        }
    }
    
    func getProductions() {
        productionsWorker.getProductions { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let productions = output.productions{
                    self.presenter?.productionsFetchedSuccessfully(items: productions)
                }
            case .failure(let error):
                self.presenter?.productionsFetchingFailed(withError: error)
            }
        }
    }
    
    func getWriters() {
        writersWorker.getWriters { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let genre = output.writers{
                    self.presenter?.writersFetchedSuccessfully(items: genre)
                }
            case .failure(let error):
                self.presenter?.writersFetchingFailed(withError: error)
            }
        }
    }
    
    func getActors() {
        actorsWorker.getActors { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let genre = output.actors{
                    self.presenter?.actorsFetchedSuccessfully(items: genre)
                }
            case .failure(let error):
                self.presenter?.actorsFetchingFailed(withError: error)
            }
        }
    }
    
    func getDirectors() {
        directorsWorker.getDirectors { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let genre = output.directors{
                    self.presenter?.directorsFetchedSuccessfully(items: genre)
                }
            case .failure(let error):
                self.presenter?.directorsFetchingFailed(withError: error)
            }
        }
    }
    
    func getSort() {
        sortWorker.getSort { [weak self] (result) in
            guard let self = self else { return }
            self.presenter?.sortFetchedSuccessfully(items: result)
        }
    }
    
    func getSortBy() {
        sortWorker.getSortBy { [weak self] (result) in
            guard let self = self else { return }
            self.presenter?.sortByFetchedSuccessfully(items: result)
        }
    }
    
}
