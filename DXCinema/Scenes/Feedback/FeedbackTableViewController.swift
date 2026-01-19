//
//  FeedbackTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 3/30/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FeedbackTableViewController: UITableViewController,FeedbackViewProtocol,FeedbackPrepareViewDelegate {
    
    var presenter: FeedbackPresenterProtocol?
    weak var feedbackPrepareView: FeedbackPrepareViewProtocol?
    var feedbackPrepareViewModule:FeedbackPrepareView?
    var segmentControl:UISegmentedControl?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        tableViewSetting()
        setRefreshControl()
        navigionItemSetting()
        setFeedbackPrepareView()
        
        presenter?.viewDidLoad()
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.tableView.bringSubviewToFront(feedbackPrepareViewModule!)
    }
    
    @objc func segmentValueChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            tableView.scrollToRow(at: IndexPath(row: 1, section: 0), at: .top, animated: true)
        case 1:
            tableView.scrollToRow(at: IndexPath(row: 2, section: 0), at: .top, animated: true)
        case 2:
            tableView.scrollToRow(at: IndexPath(row: 3, section: 0), at: .top, animated: true)
        default:
            break
        }
    }
    
    
    func showLoadingIndicator() {
        if !(self.tableView.refreshControl?.isRefreshing ?? true) {
            feedbackPrepareViewModule?.isHidden = false
            feedbackPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        feedbackPrepareViewModule?.isHidden = true
        self.tableView.refreshControl?.endRefreshing()
    }
    
    
    func showError(error: Error) {
        feedbackPrepareViewModule?.isHidden = false
        feedbackPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
    }
    
    @objc func refresh(sender:AnyObject){
        presenter?.viewDidLoad()
    }
    
    func actionRetry() {
        presenter?.viewDidLoad()
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    
}

// MARK:- view setting
extension FeedbackTableViewController {
    
    private func tableViewSetting(){
        
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.estimatedRowHeight = UITableView.automaticDimension
        self.tableView.rowHeight = UITableView.automaticDimension
        self.tableView.separatorStyle = .none
        self.tableView.keyboardDismissMode = .onDrag
        self.tableView.allowsSelection = false
        
        self.tableView.register(FeedbackDXCell.self, forCellReuseIdentifier: "FeedbackDXCell")
        self.tableView.register(FeedbackRateCell.self, forCellReuseIdentifier: "FeedbackRateCell")
        self.tableView.register(FeedbackRequestCell.self, forCellReuseIdentifier: "FeedbackRequestCell")
        self.tableView.register(FeedbackComplaintCell.self, forCellReuseIdentifier: "FeedbackComplaintCell")
        
    }
    
    private func navigionItemSetting(){
         let titles = ["Rate".localized(), "Request".localized(), "Complaint".localized()]
         
         segmentControl = UISegmentedControl(items: titles)
         segmentControl?.tintColor = UIColor.white
         segmentControl?.selectedSegmentIndex = -1
         segmentControl?.sizeToFit()
         
         segmentControl?.addTarget(self, action: #selector(FeedbackTableViewController.segmentValueChanged(_:)), for: .valueChanged)
         
         navigationItem.titleView = segmentControl
     }
    
    
    private func setFeedbackPrepareView(){
        feedbackPrepareViewModule = FeedbackPrepareView()
        feedbackPrepareView = feedbackPrepareViewModule
        feedbackPrepareView?.delegate = self
        self.tableView.addSubview(feedbackPrepareViewModule!)
        
        feedbackPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.top.bottom.equalTo(self.tableView.safeAreaLayoutGuide)
        })
        
    }
    
    private func setRefreshControl(){
        self.tableView.refreshControl = UIRefreshControl()
        self.tableView.refreshControl?.tintColor = UIColor.white
        self.tableView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
    }
    
}
