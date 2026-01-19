//
//  SeriesDetailsSeasonsCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class SeriesDetailsSeasonsCollectionViewCell:UICollectionViewCell, SeriesDetailsSeasonsCellView {
    var presenter: SeriesDetailsPresenterProtocol?
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.clipsToBounds = true
        view.layer.cornerRadius = 9
        return view
    }()
    
    let seasonName: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.textAlignment = .center
        label.font = labelTextSizes.headlineFont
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
        
        
        contentView.addSubview(posterCardView)
        posterCardView.addSubview(seasonName)
        
        posterCardView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        seasonName.snp.makeConstraints { (make) in
            make.edges.equalToSuperview().inset(4)
        }
    }
    
    func configure(viewModel: SeriesDetailsSeasonsViewModel) {
        presenter = viewModel.presenter
        seasonName.text = viewModel.name
        seasonName.textColor = viewModel.isSelected ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
    }
}
