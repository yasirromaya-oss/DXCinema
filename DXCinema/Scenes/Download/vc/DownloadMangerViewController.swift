//
//  DownloadMangerViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 2/20/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import AVKit

class DownloadMangerViewController: UIViewController {
    
    private lazy var storgeLeft = UIBarButtonItem()
    private var segmentedControl: UISegmentedControl?
    private lazy var downloadedTableView = UITableView()
    private lazy var downloadingTableView = UITableView()
    private var downloaded = [NTDownloadTask]()
    private var downloading = [NTDownloadTask]()
    private var downloadTrackRealmModel = [DownloadTrackRealmModel]()
    private let downloadingCellId = "downloadingCellId"
    private let downloadedCellId = "downloadedCellId"
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        
        setupUI()
        initdata()
        
    }
    
    @objc func segmentValueChanged(_ sender: UISegmentedControl) {
        if segmentedControl?.selectedSegmentIndex == 0 {
            downloadedTableView.isHidden = false
            downloadingTableView.isHidden = true
        } else {
            downloadedTableView.isHidden = true
            downloadingTableView.isHidden = false
        }
        initdata()
    }
    
    func initdata() {
        showFreeDiskSpace()
        self.downloaded = NTDownloadManager.shared.finishedList
        self.downloading = NTDownloadManager.shared.unFinishedList
        downloadingTableView.reloadData()
        preperDownloaded()
    }
    
    func showFreeDiskSpace(){
        let a = Int(NTCommonHelper.calculateFileSize(freeDiskSpaceInBytesImportant))
        let b = NTCommonHelper.calculateUnit(freeDiskSpaceInBytesImportant)
        
        let sizeText = "\(a) \(b)"
        
        storgeLeft.title = sizeText
    }
    
    func preperDownloaded(){
        
        for itemOne in downloaded {
            
            var title = ""
            var videoURL:URL?
            var subtitleURL:URL?
            var sizeText = ""
            
            if itemOne.type == "video" {
                title = itemOne.fileName
                videoURL = itemOne.destinationURL
                let fileSizeText = "\(Int((itemOne.fileSize?.size ?? 0)))"
                let fileSizeUnit = "\(itemOne.fileSize?.unit ?? "")"
                sizeText = "\(fileSizeText) \(fileSizeUnit)"
            }
            
            
            if (videoURL != nil) {
                for itemTwo in downloaded {
                    if (itemTwo.type == "subtitle" && itemOne.type == "video") {
                        if itemTwo.id == itemOne.id {
                            subtitleURL = itemTwo.destinationURL
                        }
                    }
                }
            }
            
            
            if (!title.isEmpty && videoURL != nil && !sizeText.isEmpty) {
                if (videoURL!.checkFileExist()) {
                    save(id: itemOne.id, title: title, urlMp4: videoURL!, urlSrt: subtitleURL, fileSize: sizeText)
                }
            }
            
        }
        
        
        fetchTracks()
        
        
    }
    
    func save(id:Int, title: String, urlMp4:URL, urlSrt:URL?, fileSize: String) {
        
        let item = DownloadTrackRealmModel()
        item.id = id
        item.title = title
        item.fileSize = fileSize
        item.videoUrl = urlMp4.absoluteString
        item.subtitleUrl = urlSrt?.absoluteString 
        
        DBManager.sharedInstance.addDataUpdate(item: item)
        
    }
    
    
    func fetchTracks(){
        
        let item = DownloadTrackRealmModel()
        downloadTrackRealmModel.removeAll()
        DBManager.sharedInstance.getDataFromDB(item: item).forEach({ (track) in
            downloadTrackRealmModel.append(track)
        })
        
        downloadedTableView.reloadData()
        
    }
    
    func deleteItem(index: Int, completionHandler: @escaping (Bool) -> ()){
        removeFromFilesMp4(index: index) { [weak self](statusMp4) in
            guard let self = self else { return }
            if statusMp4 {
                let track = self.downloadTrackRealmModel[index]
                let subtitleURL = track.subtitleUrl
                if subtitleURL != nil {
                    self.removeFromFilesSrt(index: index) {(statusSrt) in
                        if statusSrt {
                            self.removeFromDatabase(index: index, completionHandler: completionHandler)
                        }
                    }
                }else{
                    self.removeFromDatabase(index: index, completionHandler: completionHandler)
                }
            }
        }
    }
    
    func removeFromFilesMp4(index: Int , completionHandler: @escaping (Bool) -> ()){
        do {
            let track = downloadTrackRealmModel[index]
            
            let videoURL = URL(string:track.videoUrl)!
            let videoLastPathComponent = videoURL.lastPathComponent
            let videoDocumentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first as! URL
            let videoDestinationFileUrl = videoDocumentsUrl.appendingPathComponent(videoLastPathComponent)
            
            try FileManager.default.removeItem(at: videoDestinationFileUrl)
            
            completionHandler(true)
        } catch {
            print("Could not clear path: \(error)")
            completionHandler(false)
        }
        
    }
    
    func removeFromFilesSrt(index: Int , completionHandler: @escaping (Bool) -> ()){
        do {
            let track = downloadTrackRealmModel[index]
            
            let subtitleURL = URL(string:track.subtitleUrl ?? "")!
            let subtitleLastPathComponent = subtitleURL.lastPathComponent
            let subtitleDocumentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first as! URL
            let subtitleDestinationFileUrl = subtitleDocumentsUrl.appendingPathComponent(subtitleLastPathComponent)
            
            try FileManager.default.removeItem(at: subtitleDestinationFileUrl)
            
            completionHandler(true)
        } catch {
            print("Could not clear path: \(error)")
            completionHandler(false)
        }
        
    }
    
    func removeFromDatabase(index: Int, completionHandler: @escaping (Bool) -> ()){
        let track = downloadTrackRealmModel[index]
        let item = DownloadTrackRealmModel()
        if DBManager.sharedInstance.deleteFromDb(item: item, id: track.id){
            downloadTrackRealmModel.remove(at: index)
            completionHandler(true)
        }else{
            completionHandler(false)
        }
    }
    
    
}


// MARK: - UITableViewDelegate, UITableViewDataSource
extension DownloadMangerViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView.tag == 0 {
            return downloadTrackRealmModel.count
        } else {
            return downloading.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView.tag == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: downloadedCellId, for: indexPath) as! SPDownloadedViewCell
            
            let track = downloadTrackRealmModel[indexPath.row]
            
            cell.selectionStyle = .none
            
            cell.fileName.text = track.title
            cell.fileSize.text = track.fileSize
            
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: downloadingCellId, for: indexPath) as! SPDownloadingViewCell
            cell.fileInfo = downloading[indexPath.row]
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView.tag == 0 {
            let track = downloadTrackRealmModel[indexPath.row]
            
            
            if let videoURL = URL(string:track.videoUrl) {
                
                
                let videoLastPathComponent = videoURL.lastPathComponent
                let videoDocumentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first as! URL
                let videoDestinationFileUrl = videoDocumentsUrl.appendingPathComponent(videoLastPathComponent)
                
                if (videoDestinationFileUrl.checkFileExist()) {
                    
                    // Movie player
                    let moviePlayer = AVPlayerViewController()
                    moviePlayer.player = AVPlayer(url: videoDestinationFileUrl)
                    present(moviePlayer, animated: true, completion: nil)
                    
                    if let subtitleUrl = track.subtitleUrl {
                        let subtitleURL = URL(string: subtitleUrl)!
                        let subtitleLastPathComponent = subtitleURL.lastPathComponent
                        
                        let subtitleDocumentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first as! URL
                        let subtitleDestinationFileUrl = subtitleDocumentsUrl.appendingPathComponent(subtitleLastPathComponent)
                        
                        if (subtitleDestinationFileUrl.checkFileExist()) {
                            
                            moviePlayer.addSubtitles().open(fileFromRemote: subtitleDestinationFileUrl, encoding: String.Encoding.utf8)
                            moviePlayer.subtitleLabel?.textColor = UIColor.white
                            
                        }
                    }
                    
                    
                    // Play
                    moviePlayer.player?.play()
                    
                }else{
                    removeFromDatabase(index: indexPath.row) { [weak self] (status) in
                        guard let self = self else { return }
                        let alert = UIAlertController(title: "info..", message: nil, preferredStyle: .alert)
                        if locale == "ar"{
                            alert.message = "تم حذف الملف لانه متلف"
                        }else{
                            alert.message = "file deleted because it's damaged"
                        }
                        alert.addAction(UIAlertAction(title: "OK".localized(), style: .default))
                        self.present(alert, animated: true)
                    }
                }
            }
            
            
        }else{
            tableView.deselectRow(at: indexPath, animated: true)
            let cell = tableView.cellForRow(at: indexPath) as! SPDownloadingViewCell
            if cell.fileInfo?.status == .NTDownloading {
                NTDownloadManager.shared.pauseTask(downloadTask: cell.fileInfo!)
            } else if cell.fileInfo?.status == .NTPauseDownload {
                NTDownloadManager.shared.resumeTask(downloadTask: cell.fileInfo!)
            }
        }
        
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if tableView.tag == 0 {
            if editingStyle == .delete {
                deleteItem(index: indexPath.row) { [ unowned self ] (status) in
                    if status {
                        tableView.beginUpdates()
                        tableView.deleteRows(at: [indexPath], with: .automatic)
                        tableView.endUpdates()
                        self.showFreeDiskSpace()
                    }else{
                        print("delete error")
                    }
                }
            }
        }
    }
    
    
}

// MARK: - NTDownloadManagerDelegate
extension DownloadMangerViewController: NTDownloadManagerDelegate {
    func downloadRequestFinished(downloadTask: NTDownloadTask) {
        print("DownloadFinished \(downloadTask.fileName)")
        initdata()
    }
    func downloadRequestUpdateProgress(downloadTask: NTDownloadTask) {
        let cellArr = self.downloadingTableView.visibleCells
        for obj in cellArr {
            if obj.isKind(of: SPDownloadingViewCell.self) {
                let cell = obj as! SPDownloadingViewCell
                if cell.fileInfo?.fileURL == downloadTask.fileURL {
                    cell.fileInfo = downloadTask
                }
            }
        }
    }
    func downloadRequestDidStarted(downloadTask: NTDownloadTask) {
        print("Start")
    }
    func downloadRequestDidPaused(downloadTask: NTDownloadTask) {
        print("Pause")
    }
}

extension DownloadMangerViewController {
    private func setupUI() {
        
        NTDownloadManager.shared.delegate = self
        
        let titles = ["Downloaded".localized(), "Downloading".localized()]
        segmentedControl = UISegmentedControl(items: titles)
        segmentedControl?.tintColor = UIColor.white
        segmentedControl?.selectedSegmentIndex = 0
        segmentedControl?.sizeToFit()
        segmentedControl?.addTarget(self, action: #selector(DownloadMangerViewController.segmentValueChanged(_:)), for: .valueChanged)
        navigationItem.titleView = segmentedControl
        navigationItem.rightBarButtonItem = storgeLeft
        
        
        
        let rect = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        
        
        downloadedTableView = UITableView(frame: rect, style: .plain)
        downloadedTableView.tag = 0
        downloadedTableView.isHidden = false
        downloadedTableView.dataSource = self
        downloadedTableView.delegate = self
        downloadedTableView.backgroundColor = UIColor.clear
        downloadedTableView.separatorStyle = .none
        downloadedTableView.register(UINib(nibName: "SPDownloadedViewCell", bundle: nil), forCellReuseIdentifier: downloadedCellId)
        downloadedTableView.rowHeight = 80
        downloadedTableView.showsHorizontalScrollIndicator = false
        downloadedTableView.showsVerticalScrollIndicator = false
        view.addSubview(downloadedTableView)
        
        downloadedTableView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
        
        
        downloadingTableView = UITableView(frame: rect, style: .plain)
        downloadingTableView.tag = 1
        downloadingTableView.dataSource = self
        downloadingTableView.delegate = self
        downloadingTableView.isHidden = true
        downloadingTableView.backgroundColor = UIColor.clear
        downloadingTableView.separatorStyle = .none
        downloadingTableView.register(UINib(nibName: "SPDownloadingViewCell", bundle: nil), forCellReuseIdentifier: downloadingCellId)
        downloadingTableView.rowHeight = 80
        downloadingTableView.showsHorizontalScrollIndicator = false
        downloadingTableView.showsVerticalScrollIndicator = false
        view.addSubview(downloadingTableView)
        
        downloadingTableView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
    }
}

