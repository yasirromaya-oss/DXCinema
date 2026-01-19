//
//  SeriesDetailsTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import RealmSwift

class SeriesDetailsTableViewController: UITableViewController, SeriesDetailsViewProtocol,SeriesDetailsPrepareViewDelegate {
    
    weak var seriesDetailsPrepareView: SeriesDetailsPrepareViewProtocol?
    private var seriesDetailsPrepareViewModule:SeriesDetailsPrepareView?
    var presenter: SeriesDetailsPresenterProtocol?
    var notificationToken:NotificationToken?
    var downloadView:DownloadView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        notificationToken = DBManager.sharedInstance.checkDataChange { [weak self] note, realm in
            self?.tableView.reloadData()
        }
        
        
        // view settings
        tableViewSetting()
        navigionItemSetting()
        setSeriesDetailsPrepareView()
        setRefreshControl()
        
        presenter?.viewDidLoad()
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        self.tableView.bringSubviewToFront(seriesDetailsPrepareViewModule!)
    }
    
    @objc func refresh(sender:AnyObject){
        presenter?.viewDidLoad()
    }
    
    
    func showLoadingIndicator() {
        if !(self.tableView.refreshControl?.isRefreshing ?? true) {
            seriesDetailsPrepareViewModule?.isHidden = false
            seriesDetailsPrepareView?.showLoading()
        }
    }
    
    func hideLoadingIndicator() {
        seriesDetailsPrepareViewModule?.isHidden = true
        self.tableView.refreshControl?.endRefreshing()
    }
    
    func showError(error: Error) {
        seriesDetailsPrepareViewModule?.isHidden = false
        seriesDetailsPrepareView?.showError(title: "There is a problem".localized(), subTitle: error.localizedDescription)
    }
    
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func scrollToTop() {
        let indexPath = IndexPath(row: 0, section: 0)
        self.tableView.scrollToRow(at: indexPath, at: .top, animated: false)
    }
    
    func actionRetry() {
        presenter?.viewDidLoad()
    }
    
    
    func showDownloadDialog(videos: [Video], subtitles: [Subtitle]?, selectedQualityIndex: Int) {
        if downloadView == nil {
            setDownloadView()
            setDownloadViewData(videos: videos, subtitles: subtitles, selectedQualityIndex: selectedQualityIndex)
        }
    }
    
}

// view settings
extension SeriesDetailsTableViewController {
    
    private func tableViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.separatorStyle = .none
        
        self.tableView.register(SeriesDetailsHeaderTableViewCell.self, forCellReuseIdentifier: "SeriesDetailsHeaderTableViewCell")
        self.tableView.register(SeriesDetailsChildsTablViewCell.self, forCellReuseIdentifier: "SeriesDetailsChildsTablViewCell")
        self.tableView.register(SeriesDetailsPropertiesTableViewCell.self, forCellReuseIdentifier: "SeriesDetailsPropertiesTableViewCell")
        self.tableView.register(SeriesDetailsRelatedTableViewCell.self, forCellReuseIdentifier: "SeriesDetailsRelatedTableViewCell")
        
    }
    
    private func navigionItemSetting(){
        title = "Series Details".localized()
    }
    
    private func setSeriesDetailsPrepareView(){
        seriesDetailsPrepareViewModule = SeriesDetailsPrepareView()
        seriesDetailsPrepareView = seriesDetailsPrepareViewModule
        seriesDetailsPrepareView?.delegate = self
        
        self.tableView.addSubview(seriesDetailsPrepareViewModule!)
        
        seriesDetailsPrepareViewModule?.center = self.view.center
        
        seriesDetailsPrepareViewModule?.snp.makeConstraints({ (make) in
            make.leading.trailing.top.bottom.equalTo(self.tableView.safeAreaLayoutGuide)
        })
    }
    
    private func setRefreshControl(){
        self.tableView.refreshControl = UIRefreshControl()
        self.tableView.refreshControl?.tintColor = UIColor.white
        self.tableView.refreshControl!.addTarget(self, action: #selector(refresh), for: UIControl.Event.valueChanged)
        
    }
    
}

// download view
extension SeriesDetailsTableViewController: DownloadViewProtocol {
    
    func setDownloadView(){
        
        downloadView = DownloadView(frame: self.view.frame)
        downloadView?.downloadViewProtocol = self
        
        self.tableView.bringSubviewToFront(downloadView!)
        
        downloadView?.alpha = 0
        self.tableView.addSubview(downloadView!)
        
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.downloadView?.alpha = 1
        }
        
        downloadView?.snp.makeConstraints({ (make) in
            make.leading.top.trailing.bottom.equalTo(self.tableView.safeAreaLayoutGuide)
        })
        
    }
    
    func setDownloadViewData(videos: [Video], subtitles: [Subtitle]?, selectedQualityIndex: Int) {
        var videosTitle = [String]()
        
        videos.forEach { (video) in
            videosTitle.append(video.quality ?? "")
        }
        
        var isSubtitle = false
        
        if subtitles != nil {
            isSubtitle = true
        }
        
        downloadView?.createContentControl(videosTitle, selectedIndex: selectedQualityIndex, isSubtitle: isSubtitle)
        
    }
    
    
    func downloadSetting(qualityIndex: Int, isSubtitle: Bool) {
        presenter?.startDownload(qualityIndex, isSubtitle)
    }
    
    func dismissDownloadView(){
        
        UIView.animate(withDuration: 0.3, animations: { [weak self] in
            self?.downloadView?.alpha = 0
        }, completion: {  [weak self] (_) in
            self?.downloadView?.removeFromSuperview()
            self?.downloadView = nil
        })
        
    }
    
    
}
