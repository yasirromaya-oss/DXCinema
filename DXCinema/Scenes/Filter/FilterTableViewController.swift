//
//  FilterTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FilterTableViewController: UITableViewController, FilterViewProtocol,FilterPrepareViewDelegate {
    
    weak var filterPrepareView: FilterPrepareViewProtocol?
    private var filterPrepareViewModule:FilterPrepareView?
    var presenter: FilterPresenterProtocol?
    var doneFilter: ((FilterModel?) -> Void)?
    private var filterModel: FilterModel?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        tableViewSetting()
        navigionItemSetting()
        setFilterPrepareView()
        setRefreshControl()
        
        presenter?.viewDidLoad()
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        doneFilter?(filterModel)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.tableView.bringSubviewToFront(filterPrepareViewModule!)
    }
    
    
    @objc func doneTapped(_ sender: UIBarButtonItem) {
        presenter?.doneAction()
    }
    
    @objc func cancelTapped(sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
    
    func filterDone(filterModel: FilterModel) {
        self.filterModel = filterModel
        dismiss(animated: true, completion: nil)
    }
    
    @objc func refresh(sender:AnyObject){
        presenter?.viewDidLoad()
    }
    
    
    func showLoadingIndicator() {
        if !(self.tableView.refreshControl?.isRefreshing ?? true) {
            filterPrepareViewModule?.isHidden = false
            filterPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        filterPrepareViewModule?.isHidden = true
        self.tableView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        filterPrepareViewModule?.isHidden = false
        filterPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
    }
    
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func actionRetry() {
        presenter?.viewDidLoad()
    }
    
    
}

// view settings
extension FilterTableViewController {
    
    private func tableViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.separatorStyle = .none
        
        self.tableView.estimatedRowHeight = UITableView.automaticDimension
        self.tableView.rowHeight = UITableView.automaticDimension
        
        self.tableView.register(FilterGenreTableViewCell.self, forCellReuseIdentifier: "FilterGenreTableViewCell")
        self.tableView.register(FilterCountriesTableViewCell.self, forCellReuseIdentifier: "FilterCountriesTableViewCell")
        self.tableView.register(FilterProductionsTableViewCell.self, forCellReuseIdentifier: "FilterProductionsTableViewCell")
        self.tableView.register(FilterWritersTableViewCell.self, forCellReuseIdentifier: "FilterWritersTableViewCell")
        self.tableView.register(FilterActorsTableViewCell.self, forCellReuseIdentifier: "FilterActorsTableViewCell")
        self.tableView.register(FilterDirectorsTableViewCell.self, forCellReuseIdentifier: "FilterDirectorsTableViewCell")
        
        
        self.tableView.register(FilterSortTableViewCell.self, forCellReuseIdentifier: "FilterSortTableViewCell")
    }
    
    private func navigionItemSetting(){
        self.navigationController?.popoverPresentationController?.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        
        title = "Filter".localized()
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Done".localized(), style: .plain, target: self, action: #selector(doneTapped))
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Cancel".localized(), style: .plain, target: self, action: #selector(cancelTapped))
    }
    
    private func setFilterPrepareView(){
        filterPrepareViewModule = FilterPrepareView()
        filterPrepareView = filterPrepareViewModule
        filterPrepareView?.delegate = self
        
        //self.navigationController?.view.addSubview(filterPrepareViewModule!)
        
        self.tableView.addSubview(filterPrepareViewModule!)
        filterPrepareViewModule?.center = self.view.center
        
        filterPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.top.bottom.equalTo(self.tableView.safeAreaLayoutGuide)
        })
    }
    
    private func setRefreshControl(){
        self.tableView.refreshControl = UIRefreshControl()
        self.tableView.refreshControl?.tintColor = UIColor.white
        self.tableView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
        
    }
    
}
