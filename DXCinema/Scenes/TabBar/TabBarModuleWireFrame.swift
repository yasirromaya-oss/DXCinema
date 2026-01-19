//
// Created by AUTHOR
// Copyright (c) YEAR AUTHOR. All rights reserved.
//

import Foundation
import UIKit

class TabBarModuleWireFrame: TabBarModuleWireFrameProtocol {
    var rootWireframe: RootWireframe?
    
    static func installIntoWindow(rootWireFrame: RootWireframe, window: UIWindow, wireFrames:[TabBarViewProtocol]) -> TabBarModuleWireFrameProtocol{
        
                
        let view: TabBarModuleViewProtocol = TabBarModuleView()
        let presenter: TabBarModulePresenterProtocol & TabBarModuleInteractorOutputProtocol = TabBarModulePresenter()
        let interactor: TabBarModuleInteractorInputProtocol = TabBarModuleInteractor()
        let wireFrame: TabBarModuleWireFrameProtocol = TabBarModuleWireFrame()
        
        wireFrame.rootWireframe = rootWireFrame
        // Connecting
        view.presenter = presenter
        presenter.view = view
        presenter.wireFrame = wireFrame
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        
        var viewControllers = [UIViewController]()
        
        for wireFrame in wireFrames {
        
            let tabBarItem = UITabBarItem()
            tabBarItem.image = wireFrame.tabIcon
            tabBarItem.title = wireFrame.tabTitle
            let viewController = wireFrame.configuredViewController()
            
            let navigationController = UINavigationController(rootViewController: viewController)
            
            navigationController.navigationBar.isTranslucent = true
            navigationController.navigationBar.barStyle = .black
            navigationController.navigationBar.tintColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)

            
            navigationController.tabBarItem = tabBarItem
            viewController.title = wireFrame.tabTitle
            viewControllers.append(navigationController)
        }
        
        //installing tabBarController into window 
        //rest interactions can be done VIPER way
        let tabBarController = view as! UITabBarController
        tabBarController.viewControllers = viewControllers
        window.rootViewController = tabBarController
        window.makeKeyAndVisible()
        
        return wireFrame
    }

}
