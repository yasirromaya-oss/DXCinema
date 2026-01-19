//
//  FavoirteCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class FavoirteCollectionViewController: UICollectionViewController, UIPopoverPresentationControllerDelegate, FavoirteViewProtocol,FavoirtePrepareViewDelegate {
    
    var presenter: FavoirtePresenterProtocol?
    weak var favoirtePrepareView: FavoirtePrepareViewProtocol?
    private var favoirtePrepareViewModule:FavoirtePrepareView?
    lazy var refreshControl = UIRefreshControl()
    var notificationToken:NotificationToken?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        setRefreshControl()
        collectionViewSetting()
        setFavoirtePrepareView()
        
        presenter?.viewDidLoad()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [unowned self] note, realm in
            self.presenter?.viewDidLoad()
        }
        
    }
    
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            favoirtePrepareViewModule?.isHidden = false
            favoirtePrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        favoirtePrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        favoirtePrepareViewModule?.isHidden = false
        favoirtePrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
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
extension FavoirteCollectionViewController {
    
    private func collectionViewSetting(){
        title = "Favorite".localized()
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.collectionView.showsHorizontalScrollIndicator = false
        self.collectionView.showsVerticalScrollIndicator = false
        self.collectionView!.register(FavoirtePosterCollectionViewCell.self, forCellWithReuseIdentifier: "FavoirtePosterCollectionViewCell")
    }
    
    private func setFavoirtePrepareView(){
        favoirtePrepareViewModule = FavoirtePrepareView()
        favoirtePrepareView = favoirtePrepareViewModule
        favoirtePrepareView?.delegate = self
        self.view.addSubview(favoirtePrepareViewModule!)
        
        favoirtePrepareViewModule?.center = self.view.center
        
        favoirtePrepareViewModule?.snp.makeConstraints({ (make) in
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
