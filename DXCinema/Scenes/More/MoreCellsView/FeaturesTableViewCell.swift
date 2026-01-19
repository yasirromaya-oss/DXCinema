//
//  FeaturesTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/12/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FeaturesTableViewCell: UITableViewCell {
    
    let featuresCardView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.clipsToBounds = true
        view.layer.cornerRadius = 9
        return view
    }()
    
    let featuresLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let featuresIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    let featuresAccessory: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_arrow.png")
        if locale ?? "en" != "en"{
            imageView.transform = CGAffineTransform(scaleX: -1.0, y: 1.0)
        }
        return imageView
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
        
        self.addSubview(featuresCardView)
        
        featuresCardView.addSubview(featuresIcon)
        featuresCardView.addSubview(featuresLabel)
        featuresCardView.addSubview(featuresAccessory)
        
        featuresCardView.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.height.equalTo(60)
        }
        
        featuresIcon.snp.makeConstraints { (make) in
            make.leading.centerY.equalToSuperview()
            make.trailing.equalTo(featuresLabel.snp.leading)
            make.width.equalTo(60)
            make.height.equalTo(30)
        }
        
        featuresLabel.snp.makeConstraints { (make) in
            make.top.bottom.equalToSuperview()
            make.trailing.equalTo(featuresAccessory.snp.leading)
        }
        
        featuresAccessory.snp.makeConstraints { (make) in
            make.top.bottom.equalToSuperview()
            make.trailing.equalToSuperview().inset(8)
            make.width.equalTo(16)
        }
        
        
    }
    
    func configure(viewModel: FeaturesViewModel) {
        featuresCardView.layer.maskedCorners = viewModel.corner
        featuresLabel.text = viewModel.title
        featuresIcon.image = viewModel.icon
    }

}
