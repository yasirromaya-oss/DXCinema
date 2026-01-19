//
//  CellIndector.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/6/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class CellIndector: UICollectionViewCell {
    
    let activityIndictor: UIActivityIndicatorView = {
        return UIActivityIndicatorView(style: .white)
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        createView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func createView(){
        self.backgroundColor = .clear
        
        self.addSubview(activityIndictor)
        
        activityIndictor.snp.makeConstraints { (make) in
            make.center.equalToSuperview()
        }
        
        
    }
    
}
