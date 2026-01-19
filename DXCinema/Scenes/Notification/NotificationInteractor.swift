//
//  Notificationnteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class NotificationInteractor: NotificationInteractorInputProtocol {
    weak var presenter: NotificationInteractorOutputProtocol?
    
    private let notificationWorker = NotificationWorker()
    
    func getPosters() {
        notificationWorker.getResult() {  [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.notifications{
                    self.presenter?.postersFetchedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.postersFetchingFailed(withError: error)
            }
        }
    }
    
}
