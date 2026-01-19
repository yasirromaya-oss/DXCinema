//
//  HistoryCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class HistoryCollectionViewController: UICollectionViewController, UIPopoverPresentationControllerDelegate, HistoryViewProtocol,HistoryPrepareViewDelegate {
    
    var presenter: HistoryPresenterProtocol?
    weak var historyPrepareView: HistoryPrepareViewProtocol?
    private var historyPrepareViewModule:HistoryPrepareView?
    lazy var refreshControl = UIRefreshControl()
    var notificationToken:NotificationToken?
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        setRefreshControl()
        collectionViewSetting()
        setHistoryPrepareView()
        
        presenter?.viewDidLoad()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [unowned self] note, realm in
            self.presenter?.viewDidLoad()
        }
        
        
    }
    
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            historyPrepareViewModule?.isHidden = false
            historyPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        historyPrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        historyPrepareViewModule?.isHidden = false
        historyPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
    }
    
    func reloadData() {
        collectionView.reloadData()
    }
    
    @objc func refresh(sender:AnyObject){
        presenter?.viewDidLoad()
    }
    
    func actionRetry() {
        presenter?.viewDidLoad()
    }
    
    func adaptivePresentationStyle(for controller: UIPresentationController, traitCollection: UITraitCollection) -> UIModalPresentationStyle {
        return .none
    }
    
}

// view settings
extension HistoryCollectionViewController {
    
    private func collectionViewSetting(){
        title = "Histroy".localized()
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.collectionView.showsHorizontalScrollIndicator = false
        self.collectionView.showsVerticalScrollIndicator = false
        self.collectionView!.register(HistoryPosterCollectionViewCell.self, forCellWithReuseIdentifier: "HistoryPosterCollectionViewCell")
    }
    
    
    private func setHistoryPrepareView(){
        historyPrepareViewModule = HistoryPrepareView()
        historyPrepareView = historyPrepareViewModule
        historyPrepareView?.delegate = self
        self.view.addSubview(historyPrepareViewModule!)
        
        historyPrepareViewModule?.center = self.view.center
        
        historyPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(8)
        })
    }
    
    
    private func setRefreshControl(){
        self.collectionView.refreshControl = UIRefreshControl()
        self.collectionView.refreshControl?.tintColor = UIColor.white
        self.collectionView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
    }
    
    
}
