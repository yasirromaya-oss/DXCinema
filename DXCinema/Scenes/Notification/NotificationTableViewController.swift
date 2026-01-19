//
//  NotificationTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 3/30/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class NotificationTableViewController: UITableViewController,NotificationViewProtocol,NotificationPrepareViewDelegate {
    
    var presenter: NotificationPresenterProtocol?
    weak var notificationPrepareView: NotificationPrepareViewProtocol?
    var notificationPrepareViewModule:NotificationPrepareView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        tableViewSetting()
        setRefreshControl()
        setNotificationPrepareView()
        
        presenter?.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.tableView.bringSubviewToFront(notificationPrepareViewModule!)
    }
    
    func showLoadingIndicator() {
        if !(self.tableView.refreshControl?.isRefreshing ?? true) {
            notificationPrepareViewModule?.isHidden = false
            notificationPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        notificationPrepareViewModule?.isHidden = true
        self.tableView.refreshControl?.endRefreshing()
    }
    
    
    func showError(error: Error) {
        notificationPrepareViewModule?.isHidden = false
        notificationPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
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
extension NotificationTableViewController {
    
    private func tableViewSetting(){
        title = "Notifications".localized()
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.estimatedRowHeight = UITableView.automaticDimension
        self.tableView.rowHeight = UITableView.automaticDimension
        self.tableView.separatorStyle = .none
        
        self.tableView.register(NotificationPosterCell.self, forCellReuseIdentifier: "NotificationPosterCell")
        
    }
    
    
    private func setNotificationPrepareView(){
        notificationPrepareViewModule = NotificationPrepareView()
        notificationPrepareView = notificationPrepareViewModule
        notificationPrepareView?.delegate = self
        self.tableView.addSubview(notificationPrepareViewModule!)
        
        notificationPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.top.bottom.equalTo(self.tableView.safeAreaLayoutGuide)
        })
        
    }
    
    private func setRefreshControl(){
        self.tableView.refreshControl = UIRefreshControl()
        self.tableView.refreshControl?.tintColor = UIColor.white
        self.tableView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
        
    }
}
