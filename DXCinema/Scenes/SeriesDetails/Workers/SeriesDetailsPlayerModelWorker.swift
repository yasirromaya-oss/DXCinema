//
//  PlayerModelWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/16/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsPlayerModelWorker {
    
    func buildModel(posterData:Series, episodes: [Episode]) -> DXPlayerModel? {
        if episodes.isEmpty {return nil}
        
        var assetItems = [AssetItem]()
        
        episodes.forEach { (episode) in
            
            var videoSources = [VideoSource]()
            
            episode.videos?.forEach { (videoSource) in
                if let videoUrl = URL(string: videoSource.url ?? "") {
                    let videoSource = VideoSource(sourceTitel: videoSource.quality ?? "Q", sourceVideo: videoUrl)
                    videoSources.append(videoSource)
                }
            }
            
            var subtitleUrl:URL?
            
            if let subtitles = episode.subtitles {
                if !subtitles.isEmpty {
                    if let url = URL(string: subtitles[0].url ?? ""){
                        subtitleUrl = url
                    }
                }
            }
            
            
            let assetItem = AssetItem(id: episode.id ?? 1, itemTitle: episode.title ?? "", itemSubtitle: subtitleUrl, itemVideoSources: videoSources)
            
            assetItems.append(assetItem)
            
        }
        
        return DXPlayerModel(id: posterData.postID ?? 0, assetItems: assetItems)
    }
    
}
