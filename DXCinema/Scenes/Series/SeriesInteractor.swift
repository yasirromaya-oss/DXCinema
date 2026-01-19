//
//  Seriesnteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesInteractor: SeriesInteractorInputProtocol {
    weak var presenter: SeriesInteractorOutputProtocol?
    
    private let seriesWorker = SeriesWorker()
    
    func getPosters(page: Int, type: String, propertyType: [String], propertyID: [Int], sortType: String, sortBy: String) {
        seriesWorker.getResult(page: page, type: type, propertyType: propertyType, propertyID: propertyID, sortType: sortType, sortBy: sortBy)
        {  [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.result{
                    self.presenter?.postersFetchedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.postersFetchingFailed(withError: error)
            }
        }
    }
    
}

