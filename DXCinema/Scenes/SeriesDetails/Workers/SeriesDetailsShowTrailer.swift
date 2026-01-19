//
//  WritersWorker.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

class SeriesDetailsShowTrailer {
    private let networkLayer = NetworkLayer()
    
    func showTrailer(id:String) {
        guard let url = URL(string:"http://www.youtube.com/watch?v=\(id)") else { return }
        UIApplication.shared.open(url)
    }
}
