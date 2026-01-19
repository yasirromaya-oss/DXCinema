//
//  UsersVCPresenter.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import Foundation

class MorePresenter: MorePresenterProtocol{
    
    weak var view: MoreViewProtocol?
    var router: MoreRouterProtocol?
    
    
    init(view: MoreViewProtocol, router: MoreRouterProtocol) {
        self.view = view
        self.router = router
    }
    
    private var features = [FeaturesDataModel]()
    
    var numberOfFeatures: Int {
        return features.count
    }
    
    func viewDidLoad() {
        
        if features.count > 0 {
            features.removeAll()
        }
        
        setData()
        
        view?.reloadData()
        
    }
    
    private func setData(){
        
        let features1 = FeaturesDataModel(name: "Feedback".localized(), image: #imageLiteral(resourceName: "ic_feedback"), corner: [.layerMinXMaxYCorner,.layerMaxXMaxYCorner,.layerMinXMinYCorner,.layerMaxXMinYCorner])
        
        let features2 = FeaturesDataModel(name: "Downloads".localized(), image: #imageLiteral(resourceName: "ic_downloads"), corner: [] )
        let features3 = FeaturesDataModel(name: "Favorite".localized(), image: #imageLiteral(resourceName: "ic_favorite"), corner: [])
        let features4 = FeaturesDataModel(name: "Histroy".localized(), image: #imageLiteral(resourceName: "ic_history"), corner: [])
        let features5 = FeaturesDataModel(name: "Notifications".localized(), image: #imageLiteral(resourceName: "ic_notification"), corner:  [.layerMinXMaxYCorner,.layerMaxXMaxYCorner])
        
        
        
        features.append(features1)
        if isIQ {
            features.append(features2)
        }
        features.append(features3)
        features.append(features4)
        features.append(features5)
    }
    
    func featuresConfigure(cell: FeaturesTableViewCell, indexPath: IndexPath) {
        if numberOfFeatures > 0 {
            let item = features[indexPath.row]
            let model = FeaturesViewModel(title: item.name, icon: item.image, corner: item.corner)
            cell.configure(viewModel: model)
        }
    }
    
    func featuresCellDidClicked(indexPath: IndexPath) {
        if isIQ {
            switch indexPath.row {
            case 0:
                router?.navigateToFeedback(from: view)
            case 1:
                router?.navigateToDownloads(from: view)
            case 2:
                router?.navigateToFavorite(from: view)
            case 3:
                router?.navigateToHistroy(from: view)
            case 4:
                router?.navigateToNotifiaction(from: view)
            
            default:
                break
            }
        }else{
            switch indexPath.row {
            case 0:
                router?.navigateToFeedback(from: view)
            case 1:
                router?.navigateToFavorite(from: view)
            case 2:
                router?.navigateToHistroy(from: view)
            case 3:
                router?.navigateToNotifiaction(from: view)
            default:
                break
            }
        }
        
    }
    
}
