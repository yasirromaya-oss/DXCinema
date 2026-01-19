//
//  DownloadWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/16/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class SeriesDetailsDownloadWorker {
    
    func startDownloading(item:Series, singleEpisode:Episode, _ qualityIndex: Int,_ isSubtitle: Bool){
        if let videos = singleEpisode.videos{
            let videoUrl = URL(string: videos[qualityIndex].url ?? "")!
            
            var subtitleUrl:URL?
            
            if isSubtitle {
                if let subtitles = singleEpisode.subtitles{
                    if !subtitles.isEmpty {
                        subtitleUrl = URL(string: subtitles[0].url ?? "")!
                    }
                }
            }
            
            let seriesTitle = item.title ?? ""
            let singleEpisodeTitle = singleEpisode.title ?? ""
            let title = seriesTitle + " " + singleEpisodeTitle
            
            downloadVideo(id: singleEpisode.postID ?? 0, title: title, videoUrl: videoUrl, subtitleUrl: subtitleUrl)
        }
    }
    
    func downloadVideo(id:Int, title:String, videoUrl: URL, subtitleUrl:URL?){
        
        let videoUri = buildUri(title, id, type: "mp4")
        let destinationFileUrl = createDestinationFileUrl(uri: videoUri)
        
        if destinationFileUrl.checkFileExist() { showAlert(id: 0) ; return }
        
        getDownloadSize(url: videoUrl) { [unowned self] (size, error) in
            DispatchQueue.main.async {
                if error != nil { print("error getting file size") } else {
                    if size > freeDiskSpaceInBytesImportant { self.showAlert(id: 2) ; return } else {
                        
                        self.showAlert(id: 1)
                        
                        if let subtitleUrl = subtitleUrl {
                            self.downloadSubtitle(id: id, title: title + " subtitle", subtitleUrl: subtitleUrl)
                        }
                        
                        self.DownlondFromUrl(id: id, type: "video", fileName: title, fileURL: videoUrl, destinationFileUrl: destinationFileUrl)
                    }
                }
            }
        }
    }
    
    
    func downloadSubtitle(id:Int, title:String, subtitleUrl: URL){
        
        let subtitleUri = buildUri(title, id, type: "srt")
        let destinationFileUrl = createDestinationFileUrl(uri: subtitleUri)
        
        self.DownlondFromUrl(id: id, type: "subtitle", fileName: title, fileURL: subtitleUrl, destinationFileUrl: destinationFileUrl)
    }
    
    func buildUri(_ title:String,_ id:Int, type:String) -> String{
        return "\(title + id.description).\(type)"
    }
    
    func createDestinationFileUrl(uri:String) -> URL {
        let documentsUrl:URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsUrl.appendingPathComponent(uri)
    }
    
    func getDownloadSize(url: URL, completion: @escaping (Int64, Error?) -> Void) {
        let timeoutInterval = 5.0
        var request = URLRequest(url: url,
                                 cachePolicy: .reloadIgnoringLocalAndRemoteCacheData,
                                 timeoutInterval: timeoutInterval)
        request.httpMethod = "HEAD"
        URLSession.shared.dataTask(with: request) { (data, response, error) in
            let contentLength = response?.expectedContentLength ?? NSURLSessionTransferSizeUnknown
            completion(contentLength, error)
        }.resume()
    }
    
    func DownlondFromUrl(id:Int, type:String, fileName:String, fileURL:URL, destinationFileUrl:URL){
        NTDownloadManager.shared.addDownloadTask(id: id, type: type, fileName: fileName, fileURL: fileURL, destinationURL: destinationFileUrl)
    }
    
    
    func showAlert(id:Int){
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let topViewController = windowScene.windows.first?.rootViewController?.topMostViewController() else { return }
        
        let alert = UIAlertController(title: nil, message: nil, preferredStyle: .alert)
        
        switch id {
        case 0:
            alert.title = "already exits".localized()
        case 1:
            alert.title = "downloading starting".localized()
        case 2:
            alert.title = "there's no space left in the storage".localized()
        default:
            return
        }
        
        alert.addAction(UIAlertAction(title: "OK".localized(), style: .default))
        topViewController.present(alert, animated: true)
    }
}
