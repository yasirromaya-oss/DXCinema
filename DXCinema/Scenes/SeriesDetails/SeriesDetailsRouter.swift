//
//  SeriesDetailsRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit
import AVKit

class SeriesDetailsRouter:SeriesDetailsRouterProtocol {
    weak var viewController: UIViewController?
    
    
    static func createModule(id:Int) -> UIViewController {
        
        let view = SeriesDetailsTableViewController(style: .grouped)
        
        let interactor = SeriesDetailsInteractor()
        let router = SeriesDetailsRouter()
        let presenter = SeriesDetailsPresenter(view: view, interactor: interactor, router: router,id: id)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        
        return view
    }
    
    func navigateToDXPlayer(from view: SeriesDetailsViewProtocol?, model: DXPlayerModel) {
        let dxPlayer = DXPlayerViewController(playerModel: model)
        dxPlayer.modalPresentationStyle = .fullScreen
        
        if let viewController = view as? SeriesDetailsTableViewController {
            viewController.present(dxPlayer, animated: true, completion: nil)
        }
    }
    
    func navigateToAVPlayer(from view: SeriesDetailsViewProtocol?, video: URL){
        let vc = AVPlayerViewController()
        vc.player = AVPlayer(url: video)
        if let viewController = view as? SeriesDetailsTableViewController {
            viewController.present(vc, animated: true, completion: nil)
            vc.player?.play()
        }
        
    }
    
}
