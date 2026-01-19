//
//  FeedbackWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class FeedbackWorker {
    private let networkLayer = NetworkLayer()
    
    func getServices(completionHandler: @escaping (NetworkResult<ServicesModel>) -> ()) {
        networkLayer.request(FeedbackNetworkRouter.services(lang: locale ?? "en"), decodeToType: ServicesModel.self, completionHandler: completionHandler)
    }
    
    func showDX() {
        guard let url = URL(string: "https://www.facebook.com/DXCinemaApplication/") else { return }
        UIApplication.shared.open(url)
    }
    
    func postRate(rate: CGFloat, message: String, completionHandler: @escaping (NetworkResult<FeedbackModel>) -> ()) {
        networkLayer.request(FeedbackNetworkRouter.rate(message: message, rate: rate), decodeToType: FeedbackModel.self, completionHandler: completionHandler)
    }
    
    
    func postRequest(message: String,completionHandler: @escaping (NetworkResult<FeedbackModel>) -> ()) {
        networkLayer.request(FeedbackNetworkRouter.request(message: message), decodeToType: FeedbackModel.self, completionHandler: completionHandler)
    }
    
    
    func postComplaint(service: String, message: String,completionHandler: @escaping (NetworkResult<FeedbackModel>) -> ()) {
        networkLayer.request(FeedbackNetworkRouter.complaint(message: message, service: service), decodeToType: FeedbackModel.self, completionHandler: completionHandler)
    }
    
}
