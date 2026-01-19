//
//  FeedbackPosterCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FeedbackDXCell: UITableViewCell, FeedbackDXCellView {
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let posterImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.masksToBounds = true
        imageView.layer.cornerRadius = 9
        return imageView
    }()
    
    let posterBody: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.numberOfLines = 0
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        createView()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func createView(){
        self.backgroundColor = .clear
        self.selectionStyle = .none
        
        self.contentView.addSubview(posterCardView)
        posterCardView.addSubview(posterImage)
        posterCardView.addSubview(posterBody)
        
        posterCardView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview().inset(12)
        }
        
        posterImage.snp.makeConstraints { (make) in
            make.leading.trailing.top.equalToSuperview()
            make.height.equalTo(200)
        }
        
        posterBody.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(4)
            make.top.equalTo(posterImage.snp.bottom).offset(8)
        }
       
    }
    
    
    func configure(viewModel: FeedbackDXViewModel) {
        posterImage.kf.base.image = viewModel.image
        posterBody.text = viewModel.body
    }
    

    
}
