//
//  UsersVCPresenter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class FeedbackPresenter: FeedbackPresenterProtocol, FeedbackInteractorOutputProtocol{
    
    weak var view: FeedbackViewProtocol?
    var interactor: FeedbackInteractorInputProtocol?
    var router: FeedbackRouterProtocol?
    
    private var services = [String]()
    
    var numberOfServices: Int {
        return services.count
    }
    
    init(view: FeedbackViewProtocol, interactor: FeedbackInteractorInputProtocol, router: FeedbackRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        view?.showLoadingIndicator()
        
        if services.count > 0 {
            services.removeAll()
        }
        
        interactor?.getServices()
        view?.reloadData()
    }
    
    func servicesFetchedSuccessfully(results: [String]) {
        self.services = results
        
        view?.reloadData()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.view?.hideLoadingIndicator()
        }
    }
    
    func servicesFetchingFailed(withError error: Error) {
        view?.showError(error: error)
    }
    
    func ratePostedSuccessfully(results: String) {
        print(results)
    }
    
    func ratePostingFailed(withError error: Error) {
        print(error.localizedDescription)
    }
    
    func requestPostedSuccessfully(results: String) {
        
    }
    
    func requestPostingFailed(withError error: Error) {
        
    }
    
    func complaintPostedSuccessfully(results: String) {
        
    }
    
    func complaintPostingFailed(withError error: Error) {
        
    }
    
    func dxConfigure(cell: FeedbackDXCellView, indexPath: IndexPath) {
        
        let body = "Your opinion is important for us please let us know if you having any problems with the service or any suggestion to improve the service, Also you can request a song by sending it name in the feedback and our time will make sure it will be available on our cable service".localized()
        
        let model = FeedbackDXViewModel(image: UIImage(), body: body)
        cell.configure(viewModel: model)
        
    }
    
    func dxCellDidClicked() {
        interactor?.showDX()
    }
    
    func rateConfigure(cell: FeedbackRateCellView, indexPath: IndexPath) {
        
        let model = FeedbackRateViewModel(title: "Rate".localized(), messageHint: "Message".localized(), alert: "fill the feild".localized())
        cell.configure(viewModel: model)
        
    }
    
    func rateCellDidClicked(rate: CGFloat, message: String) {
        interactor?.postRate(rate: rate, message: message)
    }
    
    func requestConfigure(cell: FeedbackRequestCellView, indexPath: IndexPath) {
        let model = FeedbackRequestViewModel(title: "Request".localized(), messageHint: "Message".localized(), alert: "fill the feild".localized())
        cell.configure(viewModel: model)
    }
    
    func requestCellDidClicked(message: String) {
        interactor?.postRequest(message: message)
    }
    
    func complaintConfigure(cell: FeedbackComplaintCellView, indexPath: IndexPath) {
        let model = FeedbackComplaintViewModel(title: "Complaint".localized(), messageHint: "Message".localized(), services: services, selectedService: 2, alert: "fill the feild".localized())
        cell.configure(viewModel: model)
    }
    
    func complaintCellDidClicked(service: String, message: String) {
        interactor?.postComplaint(service: service, message: message)
    }
    
    
}
