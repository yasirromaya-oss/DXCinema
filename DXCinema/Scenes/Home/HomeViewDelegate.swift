//
//  HomeViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/19/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

extension HomeTableViewController {
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return (presenter?.numberOfCollection ?? 0) + 1
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeSliderCell", for: indexPath) as! HomeSliderCell
            
            presenter?.sliderConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        }else{
           let cell = tableView.dequeueReusableCell(withIdentifier: "HomeCollectionCell", for: indexPath) as! HomeCollectionCell
            
            presenter?.collectionConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        }
    }
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 0 {
            return cardHeight * 0.7
        }else{
            return cardHeight * 1.02
        }
    }
    
    override func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        if scrollView == tableView {
            
            if ((scrollView.contentOffset.y + scrollView.frame.size.height) >= scrollView.contentSize.height)
            {
                self.tableView.tableFooterView = spinner
                if presenter?.scrollingEnds() ?? true{
                    self.tableView.tableFooterView?.isHidden = false
                }else {
                    self.tableView.tableFooterView?.isHidden = true
                }
            }
        }
    }
    
}
