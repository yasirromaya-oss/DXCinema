//
//  Constants.swift
//  VIPER
//
//  Created by Vortex on 4/7/19.
//  Copyright © 2019 Ibtdi. All rights reserved.
//

import Foundation

struct Constants {
    static var base = "http://api.cinema.dx.com"
    static let v = "/mobile/v2"
    static let baseURL = base + v
    
    static let slider = "/slider"
    static let collections = "/collections"
    static let filter = "/filter"
    static let properties = "/properties"
    static let propertiesPagination = "/properties_pagination"
    static let feedback = "/feedback"
    static let search = "/search"
    static let movieDetails = "/movies"
    static let seriesDetails = "/series"
    static let related = "/related"
    static let seasons = "/seasons"
    static let episodes = "/episodes"
    static let view = "/view"
    static let suggestion = "/suggestion"
    static let notifications = "/notifications"
    static let posts = "/posts"
    static let rate = "/feedback/rate"
    static let complaint = "/feedback/complaint"
    static let request = "/feedback/request"
    static let services = "/feedback/services"
}


let locale = Locale.current.languageCode

enum NetworkResult<T> {
    case success(T)
    case failure(Error)
}

var isIQ = true

var colorAccent = UIColor(named: "colorAccent")

var freeDiskSpaceInBytesImportant:Int64 {
    get {
        do {
            return try URL(fileURLWithPath: NSHomeDirectory() as String).resourceValues(forKeys: [URLResourceKey.volumeAvailableCapacityForImportantUsageKey]).volumeAvailableCapacityForImportantUsage!
        } catch {
            return 0
        }
    }
}


struct labelTextSizes {
    static let titleFont:UIFont = .systemFont(ofSize: 24, weight: .regular)
    static let headlineFont:UIFont = .systemFont(ofSize: 16, weight: .semibold)
    static let subheadFont:UIFont = .systemFont(ofSize: 12, weight: .regular)
    static let smallFont:UIFont = .systemFont(ofSize: 10, weight: .regular)
}

struct postType {
    static let movies = "movies"
    static let series = "series"
}
