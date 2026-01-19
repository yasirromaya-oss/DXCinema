//
//  CategoryDetailsViewDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/24/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

extension CategoryDetailsCollectionViewController {
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return (presenter?.numberOfPoster ?? 0) + 1
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.row == presenter?.numberOfPoster {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CellIndector", for: indexPath) as! CellIndector
            
            if presenter?.scrollingEnds() ?? true {
                cell.activityIndictor.startAnimating()
            }else {
                cell.activityIndictor.stopAnimating()
            }
            
            return cell
        }else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryDetailsPosterCollectionViewCell", for: indexPath) as! CategoryDetailsPosterCollectionViewCell
            
            presenter?.posterConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        }
    }
    
    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter?.posterCellDidClicked(indexPath: indexPath)
    }
    
}


extension CategoryDetailsCollectionViewController: UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        
        var numberofItem: CGFloat = 2
        
        if (self.collectionView.bounds.width >= 100 && self.collectionView.bounds.width <= 500){
            numberofItem = 2
        }else if (self.collectionView.bounds.width >= 500 && self.collectionView.bounds.width <= 700){
            numberofItem = 3
        }else if (self.collectionView.bounds.width >= 700 && self.collectionView.bounds.width <= 1000){
            numberofItem = 4
        }else if (self.collectionView.bounds.width >= 1000 && self.collectionView.bounds.width <= 1500){
            numberofItem = 5
        }else{
            numberofItem = 2
        }
        
        let flowLayout = collectionViewLayout as! UICollectionViewFlowLayout
        let collectionViewWidth = self.collectionView.bounds.width
        let extraSpace = (numberofItem - 1) * flowLayout.minimumInteritemSpacing
        let inset = flowLayout.sectionInset.right + flowLayout.sectionInset.left
        let width = Int((collectionViewWidth - extraSpace - inset) / numberofItem)
        let height = Int(Double(width) * 1.4)
        return CGSize(width: width, height: height)
        
    }
    
}
