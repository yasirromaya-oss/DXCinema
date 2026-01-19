//
//  NotificationPosterCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class NotificationPosterCell: UITableViewCell, NotificationPosterCellView {
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.clipsToBounds = true
        view.layer.cornerRadius = 9
        return view
    }()
    
    let posterImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.masksToBounds = true
        return imageView
    }()
    
    let posterHeadline: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let posterSubline: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.numberOfLines = 0
        label.font = labelTextSizes.subheadFont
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
        
        self.addSubview(posterCardView)
        posterCardView.addSubview(posterImage)
        posterCardView.addSubview(posterHeadline)
        posterCardView.addSubview(posterSubline)
        
        posterCardView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview().inset(12)
        }
        
        posterImage.snp.makeConstraints { (make) in
            make.leading.trailing.top.equalToSuperview()
            make.height.equalTo(200)
        }
        
        posterHeadline.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(2)
            make.top.equalTo(posterImage.snp.bottom)
            make.height.equalTo(30)
        }
        
        posterSubline.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(4)
            make.top.equalTo(posterHeadline.snp.bottom)
        }
       
    }
    
    
    func configure(viewModel: NotificationPosterViewModel) {
      
        posterImage.kf.setImage(with: URL(string: viewModel.image ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])

        posterHeadline.text = viewModel.title ?? ""
        posterSubline.text = viewModel.body ?? ""
    }
    

    
}
