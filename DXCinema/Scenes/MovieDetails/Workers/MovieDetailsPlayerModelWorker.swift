//
//  PlayerModelWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/16/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class MovieDetailsPlayerModelWorker {
    
    func buildModel(postData: Movie) -> DXPlayerModel? {
        guard let videos = postData.videos else {return nil}
        
        var videoSources = [VideoSource]()
        
        videos.forEach { (videoSource) in
            if let videoUrl = URL(string: videoSource.url ?? "") {
                let videoSource = VideoSource(sourceTitel: videoSource.quality ?? "Q", sourceVideo: videoUrl)
                videoSources.append(videoSource)
            }
        }
        
        
        var assetItems = [AssetItem]()
        var subtitleUrl:URL?
        
        if let subtitles = postData.subtitles {
            if !subtitles.isEmpty {
                if let url = URL(string: subtitles[0].url ?? ""){
                    subtitleUrl = url
                }
            }
        }
        
        let assetItem = AssetItem(id: postData.id ?? 1, itemTitle: postData.title ?? "", itemSubtitle: subtitleUrl, itemVideoSources: videoSources)
        
        assetItems.append(assetItem)
        
        return DXPlayerModel(id: postData.postID ?? 0 ,assetItems: assetItems)
    }
    
}
