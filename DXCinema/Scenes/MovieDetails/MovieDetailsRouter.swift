//
//  MovieDetailsRouter.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit
import AVKit

class MovieDetailsRouter:MovieDetailsRouterProtocol {
    weak var viewController: UIViewController?
    
    
    static func createModule(id:Int) -> UIViewController {
        
        let view = MovieDetailsTableViewController(style: .grouped)
        
        let interactor = MovieDetailsInteractor()
        let router = MovieDetailsRouter()
        let presenter = MovieDetailsPresenter(view: view, interactor: interactor, router: router,id: id)
        view.presenter = presenter
        interactor.presenter = presenter
        router.viewController = view
        
        return view
    }
    
    func navigateToDXPlayer(from view: MovieDetailsViewProtocol?, model: DXPlayerModel) {
        let dxPlayer = DXPlayerViewController(playerModel: model)
        dxPlayer.modalPresentationStyle = .fullScreen
        
        if let viewController = view as? MovieDetailsTableViewController {
            viewController.present(dxPlayer, animated: true, completion: nil)
        }
    }
    
    func navigateToAVPlayer(from view: MovieDetailsViewProtocol?, video: URL){
        let vc = AVPlayerViewController()
        vc.player = AVPlayer(url: video)
        if let viewController = view as? MovieDetailsTableViewController {
            viewController.present(vc, animated: true, completion: nil)
            vc.player?.play()
        }
        
    }
    
}
