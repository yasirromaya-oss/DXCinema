//
//  Historynteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class HistoryInteractor: HistoryInteractorInputProtocol {
    weak var presenter: HistoryInteractorOutputProtocol?
    
    private let historyWorker = HistoryWorker()
    
    func getPosters(ids:[Int]) {
        historyWorker.getResult(ids: ids) {  [weak self] (result) in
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
