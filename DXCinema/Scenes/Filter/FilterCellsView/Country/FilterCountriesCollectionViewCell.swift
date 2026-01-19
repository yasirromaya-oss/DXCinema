//
//  CountriesChildCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FilterCountriesChildCollectionViewCell: UICollectionViewCell, FilterCountriesChildCellView {
    var presenter: FilterPresenterProtocol?
    
    let itemlabel : UILabel = {
        let label = UILabel()
        
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.textAlignment = .center
        label.font = labelTextSizes.subheadFont
        
        label.backgroundColor = UIColor.clear
        label.layer.borderWidth = 1
        label.layer.borderColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.layer.cornerRadius = 4
        label.layer.masksToBounds = true
        
        return label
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
        
        
        addSubview(itemlabel)
        
        itemlabel.snp.makeConstraints { (make) in
            make.leading.trailing.top.bottom.equalToSuperview()
        }
    }
    
    
    
    func configure(viewModel: FilterCountriesChildViewModel) {
        itemlabel.text = viewModel.title
    }
    
    override var isSelected: Bool {
        didSet {
            if self.isSelected {
                itemlabel.backgroundColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
                itemlabel.textColor = UIColor.black
            }
            else {
                itemlabel.backgroundColor = UIColor.clear
                itemlabel.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
            }
        }
    }
    
    
}
