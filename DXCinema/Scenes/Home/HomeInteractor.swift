//
//  UsersInteractor.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class HomeInteractor: HomeInteractorInputProtocol {
    
    weak var presenter: HomeInteractorOutputProtocol?
    
    private let sliderWorker = SliderWorker()
    private let collectionWorker = CollectionWorker()
    
    func getSlider() {
        sliderWorker.getSlider { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let slider = output.slider{
                    self.presenter?.sliderFetchedSuccessfully(items: slider)
                }
            case .failure(let error):
                self.presenter?.sliderFetchingFailed(withError: error)
            }
        }
    }
    
    func getCollection(page:Int) {
        collectionWorker.getCollection(page:page) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let collections = output.collections {
                    self.presenter?.collectionFetchedSuccessfully(items: collections)
                }
            case .failure(let error):
                self.presenter?.collectionFetchingFailed(withError: error)
            }
        }
    }
    
}
