//
//  Categorynteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class CategoryInteractor: CategoryInteractorInputProtocol {
    weak var presenter: CategoryInteractorOutputProtocol?
    
    private let categoryWorker = CategoryWorker()
    
    func getGenre() {
        categoryWorker.getGenre { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let genre = output.genres{
                    self.presenter?.genreFetchedSuccessfully(results: genre)
                }
            case .failure(let error):
                self.presenter?.genreFetchingFailed(withError: error)
            }
        }
    }
    
    func getCountries() {
        categoryWorker.getCountries() {  [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.countries{
                    self.presenter?.countriesFetchedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.countriesFetchingFailed(withError: error)
            }
        }
    }
    
}
