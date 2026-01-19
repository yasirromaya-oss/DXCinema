//
//  Searchnteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SearchInteractor: SearchInteractorInputProtocol {
    weak var presenter: SearchInteractorOutputProtocol?
    
    private let searchWorker = SearchWorker()
    
    func getPosters(page: Int, type: String, title: String) {
        searchWorker.getResult(page: page, type: type, title: title) {  [weak self] (result) in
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
