//
//  Feedbacknteractor.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class FeedbackInteractor: FeedbackInteractorInputProtocol {
    weak var presenter: FeedbackInteractorOutputProtocol?
    
    private let feedbackWorker = FeedbackWorker()
    
    func getServices() {
        feedbackWorker.getServices() {  [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.services{
                    self.presenter?.servicesFetchedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.servicesFetchingFailed(withError: error)
            }
        }
    }
    
    func showDX() {
        feedbackWorker.showDX()
    }
    
    func postRate(rate: CGFloat, message: String) {
        feedbackWorker.postRate(rate: rate, message: message) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.msg{
                    self.presenter?.ratePostedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.ratePostingFailed(withError: error)
            }
        }
    }
    
    func postRequest(message: String) {
        feedbackWorker.postRequest(message: message) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.msg{
                    self.presenter?.requestPostedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.requestPostingFailed(withError: error)
            }
        }
    }
    
    func postComplaint(service: String, message: String) {
        feedbackWorker.postComplaint(service: service, message: message) { [weak self] (result) in
            guard let self = self else { return }
            switch result {
            case .success(let output):
                if let result = output.msg{
                    self.presenter?.complaintPostedSuccessfully(results:result)
                }
            case .failure(let error):
                self.presenter?.complaintPostingFailed(withError: error)
            }
        }
    }
    
}
