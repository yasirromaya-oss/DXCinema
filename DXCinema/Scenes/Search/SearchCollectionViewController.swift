//
//  SearchCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class SearchCollectionViewController: UICollectionViewController,SearchViewProtocol,SearchPrepareViewDelegate {
    
    var presenter: SearchPresenterProtocol?
    weak var searchPrepareView: SearchPrepareViewProtocol?
    private var searchPrepareViewModule:SearchPrepareView?
    lazy var refreshControl = UIRefreshControl()
    var notificationToken:NotificationToken?
    
    var isScope = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view setting
        collectionViewSetting()
        setRefreshControl()
        setSearchPrepareView()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [unowned self] note, realm in
            self.collectionView.reloadData()
        }
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        presenter?.clean()
        searchPrepareViewModule?.isHidden = true
    }
        
    
    @objc func refresh(sender:AnyObject){
        presenter?.reload()
    }
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            searchPrepareViewModule?.isHidden = false
            searchPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        searchPrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        searchPrepareViewModule?.isHidden = false
        searchPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
    }
    
    func showMessage(title:String){
        searchPrepareViewModule?.isHidden = false
        
        let headline = "Make sure that all words are spelled correctly".localized()
        let option1 = "Try different keywords".localized()
        let option2 = "Try more general keywords".localized()
        let option3 = "Try fewer keywords".localized()
        let and = " \n "
        let dot = "•"
        
        let des = headline + and + dot + option1 + and + dot + option2 + and + dot + option3
        
        searchPrepareView?.showMessage(title: "No result for ".localized() + "'" + title + "'", subTitle: des)
    }
    
    func reloadData() {
        collectionView.reloadData()
    }
    
    func actionRetry() {
        presenter?.reload()
    }
    
    
}

// view settings
extension SearchCollectionViewController {
    
    private func collectionViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.collectionView.keyboardDismissMode = .onDrag
        self.collectionView.showsHorizontalScrollIndicator = false
        self.collectionView.showsVerticalScrollIndicator = false
        self.collectionView!.register(CellIndector.self, forCellWithReuseIdentifier: "CellIndector")
        self.collectionView!.register(SearchPosterCollectionViewCell.self, forCellWithReuseIdentifier: "SearchPosterCollectionViewCell")
    }
    
    
    private func setRefreshControl(){
        self.collectionView.refreshControl = UIRefreshControl()
        self.collectionView.refreshControl?.tintColor = UIColor.white
        self.collectionView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
    }
    
    private func setSearchPrepareView(){
        searchPrepareViewModule = SearchPrepareView()
        searchPrepareView = searchPrepareViewModule
        searchPrepareView?.delegate = self
        self.view.addSubview(searchPrepareViewModule!)
        
        searchPrepareViewModule?.center = self.view.center
        
        searchPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(8)
        })
    }
    
}
