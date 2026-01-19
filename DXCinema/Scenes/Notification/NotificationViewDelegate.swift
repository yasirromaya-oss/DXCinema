//
//  NotificationViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/13/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

extension NotificationTableViewController {
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfPoster ?? 0
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationPosterCell", for: indexPath) as! NotificationPosterCell
        
        presenter?.posterConfigure(cell: cell, indexPath: indexPath)
        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        presenter?.posterCellDidClicked(indexPath: indexPath)
    }
}
