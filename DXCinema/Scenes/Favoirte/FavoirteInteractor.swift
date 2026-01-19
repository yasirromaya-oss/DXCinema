//
//  Favoirtenteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class FavoirteInteractor: FavoirteInteractorInputProtocol {
    weak var presenter: FavoirteInteractorOutputProtocol?
    
    private let favoirteWorker = FavoirteWorker()
    
    func getPosters(ids:[Int]) {
        favoirteWorker.getResult(ids: ids) {  [weak self] (result) in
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
