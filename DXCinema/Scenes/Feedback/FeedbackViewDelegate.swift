//
//  FeedbackViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/13/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation

extension FeedbackTableViewController {
    
    @objc func rateActionButtonRun(_ sender:UIButton){
        let index = IndexPath(row: sender.tag, section: 0)
        let cell: FeedbackRateCell = self.tableView.cellForRow(at: index) as! FeedbackRateCell
        let message = cell.posterMessage.text!
        let rate = CGFloat(cell.rate)
        
        if message.count > 6 {
            presenter?.rateCellDidClicked(rate: rate, message: message)
            cell.posterMessage.text = ""
            cell.posterAlert.text = "Sent succesfully".localized()
        }else{
            cell.posterAlert.text = "fill the field correctly".localized()
        }
        
        
    }
    
    
    @objc func requestActionButtonRun(_ sender:UIButton){
        
        let index = IndexPath(row: sender.tag, section: 0)
        let cell: FeedbackRequestCell = self.tableView.cellForRow(at: index) as! FeedbackRequestCell
        let message = cell.posterMessage.text!
        
        if message.count > 6 {
            presenter?.requestCellDidClicked(message: message)
            cell.posterMessage.text = ""
            cell.posterAlert.text = "Sent succesfully".localized()
        }else{
            cell.posterAlert.text = "fill the field correctly".localized()
        }
        
        
    }
    
    @objc func complaintActionButtonRun(_ sender:UIButton){
        
        let index = IndexPath(row: sender.tag, section: 0)
        let cell: FeedbackComplaintCell = self.tableView.cellForRow(at: index) as! FeedbackComplaintCell
        let message = cell.posterMessage.text!
        let service = cell.service
        
        if message.count > 6 {
            presenter?.complaintCellDidClicked(service: service, message: message)
            cell.posterMessage.text = ""
            cell.posterAlert.text = "Sent succesfully".localized()
        }else{
            cell.posterAlert.text = "fill the field correctly".localized()
        }
        
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 4
    }
    
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "FeedbackDXCell", for: indexPath) as! FeedbackDXCell
            
            presenter?.dxConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "FeedbackRateCell", for: indexPath) as! FeedbackRateCell
            
            presenter?.rateConfigure(cell: cell, indexPath: indexPath)
            
            cell.actionButton.tag = indexPath.row
            cell.actionButton.addTarget(self, action: #selector(FeedbackTableViewController.rateActionButtonRun(_:)), for: .touchUpInside)
            
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: "FeedbackRequestCell", for: indexPath) as! FeedbackRequestCell
            
            presenter?.requestConfigure(cell: cell, indexPath: indexPath)
            
            cell.actionButton.tag = indexPath.row
            cell.actionButton.addTarget(self, action: #selector(FeedbackTableViewController.requestActionButtonRun(_:)), for: .touchUpInside)
            
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: "FeedbackComplaintCell", for: indexPath) as! FeedbackComplaintCell
            
            presenter?.complaintConfigure(cell: cell, indexPath: indexPath)
            
            cell.actionButton.tag = indexPath.row
            cell.actionButton.addTarget(self, action: #selector(FeedbackTableViewController.complaintActionButtonRun(_:)), for: .touchUpInside)
            
            return cell
            
        default:
            return UITableViewCell()
            
        }
        
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0 {
            presenter?.dxCellDidClicked()
        }
    }
    
}
