//
// Created by AUTHOR
// Copyright (c) YEAR AUTHOR. All rights reserved.
//

import Foundation
import UIKit

class TabBarModuleView: UITabBarController, TabBarModuleViewProtocol
{
    var presenter: TabBarModulePresenterProtocol?
    
    override func viewDidLoad() {
        tabBar.isTranslucent = true
        tabBar.barStyle = .black
        tabBar.tintColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
    }
}
