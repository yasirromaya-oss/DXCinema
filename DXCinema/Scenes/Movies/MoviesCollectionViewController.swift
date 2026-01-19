//
//  MoviesCollectionViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class MoviesCollectionViewController: UICollectionViewController, UIPopoverPresentationControllerDelegate, MoviesViewProtocol,MoviesPrepareViewDelegate {
    
    var presenter: MoviesPresenterProtocol?
    weak var moviesPrepareView: MoviesPrepareViewProtocol?
    private var moviesPrepareViewModule:MoviesPrepareView?
    private var effectView:UIVisualEffectView?
    lazy var refreshControl = UIRefreshControl()
    var notificationToken:NotificationToken?

    
    
    var doneFilter: ((FilterModel?) -> Void)?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        // view settings
        setRefreshControl()
        collectionViewSetting()
        navigionItemSetting()
        setDoneFilterCallback()
        setMoviesPrepareView()
        
        presenter?.viewDidLoad()
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [unowned self] note, realm in
            self.collectionView.reloadData()
        }
        
        
    }
    
    @objc func showFilter(_ sender: UIBarButtonItem) {
        makeEffectView()
        presenter?.showFilter(sender: sender)
    }
    
    private func setDoneFilterCallback(){
        doneFilter = { [weak self] (filterModel) in
            self?.removeEffectView()
            if let model = filterModel {
                self?.presenter?.filter(filterModel: model)
            }
        }
    }
    
    
    func showLoadingIndicator() {
        if !(self.collectionView.refreshControl?.isRefreshing ?? true) {
            moviesPrepareViewModule?.isHidden = false
            moviesPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        moviesPrepareViewModule?.isHidden = true
        self.collectionView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        moviesPrepareViewModule?.isHidden = false
        moviesPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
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
extension MoviesCollectionViewController {
    
    private func collectionViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.collectionView.showsHorizontalScrollIndicator = false
        self.collectionView.showsVerticalScrollIndicator = false
        self.collectionView!.register(MoviesPosterCollectionViewCell.self, forCellWithReuseIdentifier: "MoviesPosterCollectionViewCell")
        self.collectionView!.register(CellIndector.self, forCellWithReuseIdentifier: "CellIndector")
    }
    
    private func navigionItemSetting(){
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: #imageLiteral(resourceName: "filter.png"), style: .plain, target: self, action: #selector(MoviesCollectionViewController.showFilter(_:)))
    }
    
    
    private func setMoviesPrepareView(){
        moviesPrepareViewModule = MoviesPrepareView()
        moviesPrepareView = moviesPrepareViewModule
        moviesPrepareView?.delegate = self
        self.view.addSubview(moviesPrepareViewModule!)
        
        moviesPrepareViewModule?.center = self.view.center
        
        moviesPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(8)
        })
    }
    
    private func makeEffectView() {
        let effect: UIBlurEffect = UIBlurEffect(style: .dark)
        effectView = UIVisualEffectView(effect: effect)
        effectView?.frame = self.view.bounds
        
        if let view = effectView {
            self.view.addSubview(view)

            view.snp.makeConstraints({ (make) in
                make.edges.equalToSuperview()
            })
        }
        
    }
    
    
    private func removeEffectView(){
        if effectView != nil {
            self.effectView?.removeFromSuperview()
            self.effectView = nil
        }
    }
    
    
    private func setRefreshControl(){
        self.collectionView.refreshControl = UIRefreshControl()
        self.collectionView.refreshControl?.tintColor = UIColor.white
        self.collectionView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
    }
    
    
    
    
}
