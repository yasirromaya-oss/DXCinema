//
//  FilterViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation


extension FilterTableViewController {
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        return presenter?.numberOfSection ?? 0
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return 1
    }
    
    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return "Sort".localized()
        case 1:
            return "Genre".localized()
        case 2:
            return "Countries".localized()
        case 3:
            return "Productions".localized()
        case 4:
            return "Writers".localized()
        case 5:
            return "Actors".localized()
        case 6:
            return "Directors".localized()
        default:
            return ""
        }
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterSortTableViewCell", for: indexPath) as! FilterSortTableViewCell
            
            presenter?.sortConfigure(cell: cell)
            
            return cell
        case 1:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterGenreTableViewCell", for: indexPath) as! FilterGenreTableViewCell
            
            presenter?.genreConfigure(cell: cell)
            
            return cell
        case 2:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterCountriesTableViewCell", for: indexPath) as! FilterCountriesTableViewCell
            
            presenter?.countriesConfigure(cell: cell)
            
            return cell
            
        case 3:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterProductionsTableViewCell", for: indexPath) as! FilterProductionsTableViewCell
            
            presenter?.productionsConfigure(cell: cell)
            
            return cell
        case 4:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterWritersTableViewCell", for: indexPath) as! FilterWritersTableViewCell
            
            presenter?.writersConfigure(cell: cell)
            
            return cell
            
        case 5:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterActorsTableViewCell", for: indexPath) as! FilterActorsTableViewCell
            
            presenter?.actorsConfigure(cell: cell)
            
            return cell
        case 6:
            let cell =  tableView.dequeueReusableCell(withIdentifier: "FilterDirectorsTableViewCell", for: indexPath) as! FilterDirectorsTableViewCell
            
            presenter?.directorsConfigure(cell: cell)
            
            return cell
            
        default:
            return UITableViewCell()
        }
        
    }
    
    
}
