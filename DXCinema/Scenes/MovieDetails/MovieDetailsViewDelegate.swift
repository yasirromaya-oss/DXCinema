//
//  MovieDetailsViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation


extension MovieDetailsTableViewController {
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "MovieDetailsHeaderTableViewCell", for: indexPath) as! MovieDetailsHeaderTableViewCell
            
            presenter?.headerConfigure(cell: cell)
            
            return cell
        case 1:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "MovieDetailsPropertiesTableViewCell", for: indexPath) as! MovieDetailsPropertiesTableViewCell
            
            presenter?.propertiesConfigure(cell: cell)
            
            return cell
        case 2:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "MovieDetailsRelatedTableViewCell", for: indexPath) as! MovieDetailsRelatedTableViewCell
            
            presenter?.relatedConfigure(cell: cell)
            
            return cell
        default:
            return UITableViewCell()
        }
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 0:
            return 280
        case 1:
            return UITableView.automaticDimension
        case 2:
            return 280
        default:
            return 0
        }
        
    }
    
    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        return UIView()
    }
    
    override func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 0.0
    }
    
}
