//
//  FeedbackProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation


protocol FeedbackViewProtocol: AnyObject {
    var presenter: FeedbackPresenterProtocol? { get set }
    func showLoadingIndicator()
    func hideLoadingIndicator()
    func showError(error:Error)
    func reloadData()
}

protocol FeedbackPresenterProtocol: AnyObject {
    var view: FeedbackViewProtocol? { get set }
    var interactor: FeedbackInteractorInputProtocol? { get set }
    var router: FeedbackRouterProtocol? { get set }
    
    var numberOfServices: Int { get }
    
    func viewDidLoad()
    
    func dxConfigure(cell: FeedbackDXCellView, indexPath: IndexPath)
    func dxCellDidClicked()
    
    func rateConfigure(cell: FeedbackRateCellView, indexPath: IndexPath)
    func rateCellDidClicked(rate:CGFloat, message:String)
    
    func requestConfigure(cell: FeedbackRequestCellView, indexPath: IndexPath)
    func requestCellDidClicked(message:String)
    
    func complaintConfigure(cell: FeedbackComplaintCellView, indexPath: IndexPath)
    func complaintCellDidClicked(service:String, message:String)
    
}

protocol FeedbackRouterProtocol: AnyObject {
    
}

protocol FeedbackInteractorInputProtocol {
    var presenter: FeedbackInteractorOutputProtocol? { get set }
    func getServices()
    func showDX()
    func postRate(rate:CGFloat, message:String)
    func postRequest(message:String)
    func postComplaint(service:String, message:String)
}

protocol FeedbackInteractorOutputProtocol: AnyObject {
    func servicesFetchedSuccessfully(results: [String])
    func servicesFetchingFailed(withError error: Error)
    
    func ratePostedSuccessfully(results: String)
    func ratePostingFailed(withError error: Error)
    
    func requestPostedSuccessfully(results: String)
    func requestPostingFailed(withError error: Error)
    
    func complaintPostedSuccessfully(results: String)
    func complaintPostingFailed(withError error: Error)
}


protocol FeedbackDXCellView {
    func configure(viewModel: FeedbackDXViewModel)
}

protocol FeedbackRateCellView {
    func configure(viewModel: FeedbackRateViewModel)
}

protocol FeedbackRequestCellView {
    func configure(viewModel: FeedbackRequestViewModel)
}

protocol FeedbackComplaintCellView {
    func configure(viewModel: FeedbackComplaintViewModel)
}


