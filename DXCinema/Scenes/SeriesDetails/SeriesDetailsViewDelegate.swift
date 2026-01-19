//
//  SeriesDetailsViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation


extension SeriesDetailsTableViewController {
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "SeriesDetailsHeaderTableViewCell", for: indexPath) as! SeriesDetailsHeaderTableViewCell
            
            presenter?.headerConfigure(cell: cell)
            
            return cell
            
        case 1:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "SeriesDetailsChildsTablViewCell", for: indexPath) as! SeriesDetailsChildsTablViewCell
            
            presenter?.seriesChildsConfigure(cell: cell)
            
            return cell
            
        case 2:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "SeriesDetailsPropertiesTableViewCell", for: indexPath) as! SeriesDetailsPropertiesTableViewCell
            
            presenter?.propertiesConfigure(cell: cell)
            
            return cell
        case 3:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "SeriesDetailsRelatedTableViewCell", for: indexPath) as! SeriesDetailsRelatedTableViewCell
            
            presenter?.relatedConfigure(cell: cell)
            
            return cell
        default:
            return UITableViewCell()
        }
        
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 0:
            return 250
        case 1:
            return UITableView.automaticDimension
        case 2:
            return UITableView.automaticDimension
        case 3:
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
