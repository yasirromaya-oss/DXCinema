//
//  MixWorker.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/8/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class SliderWorker {
    private let networkLayer = NetworkLayer()
    
    func getSlider(completionHandler: @escaping (NetworkResult<SliderModel>) -> ()) {
        networkLayer.request(SliderNetworkRouter.slider, decodeToType: SliderModel.self, completionHandler: completionHandler)
    }
}
