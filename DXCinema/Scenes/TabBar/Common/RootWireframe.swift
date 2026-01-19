//
//  RootWireframe.swift
//  VIPERTabs
//
//  Created by MessageCue on 14/11/2016.
//  Copyright © 2016 Simapps. All rights reserved.
//

import Foundation
import UIKit

class RootWireframe: NSObject {
    var window: UIWindow!
    var tabBarModuleWireframe: TabBarModuleWireFrameProtocol?
    
    init(window: UIWindow) {
        super.init()
        self.window = window
    }
    
    func installViewIntoRootViewController() {
        
        var wireframes = [TabBarViewProtocol]()
        
        
        let HomeModuleRouter : HomeRouterProtocol = HomeRouter()
        wireframes.append(HomeModuleRouter as! TabBarViewProtocol)
        
        let MoviesModuleRouter : MoviesRouterProtocol = MoviesRouter()
        wireframes.append(MoviesModuleRouter as! TabBarViewProtocol)
        
        let SeriesModuleRouter : SeriesRouterProtocol = SeriesRouter()
        wireframes.append(SeriesModuleRouter as! TabBarViewProtocol)
        
        let CategoryModuleRouter : CategoryRouterProtocol = CategoryRouter()
        wireframes.append(CategoryModuleRouter as! TabBarViewProtocol)
        
        let MoreModuleRouter : MoreRouterProtocol = MoreRouter()
        wireframes.append(MoreModuleRouter as! TabBarViewProtocol)
        
        
        self.tabBarModuleWireframe = TabBarModuleWireFrame.installIntoWindow(rootWireFrame: self, window: self.window, wireFrames: wireframes)
    }
}
