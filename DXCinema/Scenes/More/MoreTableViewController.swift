//
//  MoreTableViewController.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 4/5/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class MoreTableViewController: UITableViewController , MoreViewProtocol{
    var presenter: MorePresenterProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        (UIApplication.shared.delegate as! AppDelegate).restrictRotation = .portrait
        
        // view setting
        tableViewSetting()
        
        presenter?.viewDidLoad()
        
    }
    
    
    func reloadData() {
        self.tableView.reloadData()
    }
    
}

// MARK:- view setting
extension MoreTableViewController {
    
    private func tableViewSetting(){
        self.view.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        self.tableView.showsHorizontalScrollIndicator = false
        self.tableView.showsVerticalScrollIndicator = false
        self.tableView.separatorStyle = .none
        
        self.tableView.register(FeaturesTableViewCell.self, forCellReuseIdentifier: "FeaturesTableViewCell")
    }
}
