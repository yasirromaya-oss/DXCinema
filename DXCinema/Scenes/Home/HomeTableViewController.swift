//
//  HomeTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class HomeTableViewController: UITableViewController,HomeViewProtocol {
    
    var presenter: HomePresenterProtocol?
    var notificationToken:NotificationToken?
    lazy var spinner = UIActivityIndicatorView(style: .white)
    
    var cardWidth:CGFloat = 0.0
    var cardHeight:CGFloat = 0.0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
       
        // View setting
        tableViewSetting()
        setRefreshControl()
     
        presenter?.viewDidLoad()
       
        setCardSize()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [weak self] note, realm in
            self?.tableView.reloadData()
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if #available(iOS 11.0, *) {
            navigationItem.hidesSearchBarWhenScrolling = false
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if #available(iOS 11.0, *) {
            navigationItem.hidesSearchBarWhenScrolling = true
        }
    }
    
    func showLoadingIndicator() {
        // Loading indicator removed
        self.tableView.refreshControl?.endRefreshing()
    }
    
    func hideLoadingIndicator() {
        self.tableView.refreshControl?.endRefreshing()
    }
    
    
    func showError(error: Error) {
        // Error display removed
    }
    
    @objc func refresh(sender:AnyObject){
        presenter?.viewDidLoad()
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    
}

// MARK:- view setting
extension HomeTableViewController {
    
    private func tableViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tableView.keyboardDismissMode = .onDrag
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.separatorStyle = .none
        
        self.tableView.register(HomeSliderCell.self, forCellReuseIdentifier: "HomeSliderCell")
        self.tableView.register(HomeCollectionCell.self, forCellReuseIdentifier: "HomeCollectionCell")
        
        spinner.frame = CGRect(x: CGFloat(0), y: CGFloat(0), width: tableView.bounds.width, height: CGFloat(44))
        spinner.startAnimating()
        
        self.tableView.tableFooterView = spinner
    }
    
    private func setCardSize(){
        cardWidth = 185.0
        cardHeight = cardWidth * 1.4
    }
    
    private func setRefreshControl(){
        self.tableView.refreshControl = UIRefreshControl()
        self.tableView.refreshControl?.tintColor = UIColor.white
        self.tableView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
        
    }
}
