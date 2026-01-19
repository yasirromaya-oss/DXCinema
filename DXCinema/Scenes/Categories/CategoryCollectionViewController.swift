//
//  CategoryCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit


class CategoryCollectionViewController: UICollectionViewController, CategoryViewProtocol,CategoryPrepareViewDelegate {
    
    var presenter: CategoryPresenterProtocol?
    weak var categoryPrepareView: CategoryPrepareViewProtocol?
    private var categoryPrepareViewModule:CategoryPrepareView?
    lazy var refreshControl = UIRefreshControl()
    var cardWidth:CGFloat = 0.0
    var cardHeight:CGFloat = 0.0
    var cellPerRow = 1
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        setRefreshControl()
        collectionViewSetting()
        setCardSize()
        setCategoryPrepareView()
        
        presenter?.viewDidLoad()
        
        
    }
    
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            categoryPrepareViewModule?.isHidden = false
            categoryPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        categoryPrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        categoryPrepareViewModule?.isHidden = false
        categoryPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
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
    
}

// view settings
extension CategoryCollectionViewController {
    
    private func collectionViewSetting(){
        
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        
        collectionView.register(CategoryHeaderView.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "CategoryHeaderView")
        
        collectionView!.register(CategoryCountriesCollectionViewCell.self, forCellWithReuseIdentifier: "CategoryCountriesCollectionViewCell")
    }
    
    private func setCategoryPrepareView(){
        categoryPrepareViewModule = CategoryPrepareView()
        categoryPrepareView = categoryPrepareViewModule
        categoryPrepareView?.delegate = self
        self.view.addSubview(categoryPrepareViewModule!)
        
        categoryPrepareViewModule?.center = self.view.center
        
        categoryPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(8)
        })
    }
    
    private func setRefreshControl(){
        self.collectionView.refreshControl = UIRefreshControl()
        self.collectionView.refreshControl?.tintColor = UIColor.white
        self.collectionView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
    }
    
    
    private func setCardSize(){
        while !(cardWidth >= 145.0 && cardWidth <= 200){
            
            let marginsAndInsets:CGFloat = 10 + 10 + 10 * CGFloat(cellPerRow - 1)
            cardWidth = ((collectionView.frame.width - marginsAndInsets) / CGFloat(cellPerRow)).rounded(.down)
            
            cellPerRow += 1
        }
        
        cardHeight = 40
        
    }
    
    
}
