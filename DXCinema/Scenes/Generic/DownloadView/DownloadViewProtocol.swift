//
//  DownloadViewProtocol.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 7/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

protocol DownloadViewProtocol: AnyObject {
    func downloadSetting(qualityIndex:Int, isSubtitle:Bool)
    func dismissDownloadView()
}
