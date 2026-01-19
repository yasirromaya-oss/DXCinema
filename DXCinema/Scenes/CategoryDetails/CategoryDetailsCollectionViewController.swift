//
//  CategoryDetailsCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class CategoryDetailsCollectionViewController: UICollectionViewController, UIPopoverPresentationControllerDelegate, CategoryDetailsViewProtocol,CategoryDetailsPrepareViewDelegate {
    
    var presenter: CategoryDetailsPresenterProtocol?
    weak var categoryDetailsPrepareView: CategoryDetailsPrepareViewProtocol?
    private var categoryDetailsPrepareViewModule:CategoryDetailsPrepareView?
    lazy var refreshControl = UIRefreshControl()
    var segmentControl:UISegmentedControl?
    var notificationToken:NotificationToken?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        setRefreshControl()
        collectionViewSetting()
        navigionItemSetting()
        setCategoryDetailsPrepareView()
        
        presenter?.viewDidLoad()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [unowned self] note, realm in
            self.collectionView.reloadData()
        }
        
    }
    
    @objc func segmentValueChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
            presenter?.typeValueChanged(type: "movies")
        }else{
            presenter?.typeValueChanged(type: "series")
        }
    }
    
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            categoryDetailsPrepareViewModule?.isHidden = false
            categoryDetailsPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        categoryDetailsPrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        categoryDetailsPrepareViewModule?.isHidden = false
        categoryDetailsPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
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
extension CategoryDetailsCollectionViewController {
    
    private func collectionViewSetting(){
        
        self.collectionView.showsHorizontalScrollIndicator = false
        self.collectionView.showsVerticalScrollIndicator = false
        
        self.collectionView!.register(CategoryDetailsPosterCollectionViewCell.self, forCellWithReuseIdentifier: "CategoryDetailsPosterCollectionViewCell")
        self.collectionView!.register(CellIndector.self, forCellWithReuseIdentifier: "CellIndector")
    }
    
    private func navigionItemSetting(){
        let titles = ["Movies".localized(), "Series".localized()]
        
        segmentControl = UISegmentedControl(items: titles)
        segmentControl?.tintColor = UIColor.white
        segmentControl?.selectedSegmentIndex = 0
        segmentControl?.sizeToFit()
        
        segmentControl?.addTarget(self, action: #selector(CategoryDetailsCollectionViewController.segmentValueChanged(_:)), for: .valueChanged)
        
        navigationItem.titleView = segmentControl
    }
    
    private func setCategoryDetailsPrepareView(){
        categoryDetailsPrepareViewModule = CategoryDetailsPrepareView()
        categoryDetailsPrepareView = categoryDetailsPrepareViewModule
        categoryDetailsPrepareView?.delegate = self
        self.view.addSubview(categoryDetailsPrepareViewModule!)
        
        categoryDetailsPrepareViewModule?.center = self.view.center
        
        categoryDetailsPrepareViewModule?.snp.makeConstraints({ (make) in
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
