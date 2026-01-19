//
//  NTDownloadTask.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/16/20.
//  Copyright © 2020 DXCinema. All rights reserved.

import Foundation

public typealias size = (size: Float, unit: String)

public enum NTDownloadStatus: Int {
    
    case NTDownloading
    case NTPauseDownload
    case NTFinishedDownload
    case NTFailed
    case NTUnknown
    
    var status: NTDownloadStatus {
        switch self.rawValue {
        case 0:
            return .NTDownloading
        case 1, 2:
            return .NTPauseDownload
        case 3:
            return .NTFinishedDownload
        case 4:
            return .NTFailed
        default:
            return .NTUnknown
        }
    }
}

open class NTDownloadTask: NSObject {
    
    
    
    open var id: Int
    open var type: String
    open var fileName: String
    open var fileURL: URL
    open var destinationURL: URL
    open var status: NTDownloadStatus?
    open var downloadedFileSize: size?
    open var fileSize: size?
    open var progress: Float = 0
    open var task: URLSessionDownloadTask?
    
    
    
    init(id:Int, type:String, fileName: String, fileURL: URL, destinationURL:URL) {
        self.id = id
        self.type = type
        self.fileName = fileName
        self.fileURL = fileURL
        self.destinationURL = destinationURL
    }
}
