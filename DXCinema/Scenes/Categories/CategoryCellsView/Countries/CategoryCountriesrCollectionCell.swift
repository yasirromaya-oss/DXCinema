//
//  CategoryCountriesCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/19/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import Kingfisher

class CategoryCountriesCollectionViewCell: UICollectionViewCell,CategoryCountriesCellView {
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.clipsToBounds = true
        view.layer.cornerRadius = 9
        return view
    }()
    
    let countryImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 15.1
        imageView.clipsToBounds = true
        return imageView
    }()
    
    let countryTitle: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let countryCount: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let posterTitleStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 0
        return stackView
    }()
    
    let posterStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 12
        return stackView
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
        
        self.addSubview(posterCardView)
        
        posterCardView.addSubview(posterStackView)
        
        posterStackView.addArrangedSubview(countryImage)
        posterStackView.addArrangedSubview(posterTitleStackView)
        
        posterTitleStackView.addArrangedSubview(countryTitle)
        posterTitleStackView.addArrangedSubview(countryCount)
        
        posterCardView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
        
        posterStackView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview().inset(4)
        }
        
        countryImage.snp.makeConstraints { (make) in
            make.width.height.equalTo(30)
        }
        
        
    }
    
    
    func configure(viewModel: CategoryCountriesViewModel) {
        
        guard let item = viewModel.datum else {return}
        
        countryTitle.text = item.name ?? ""
        countryCount.text = String(item.postCounter ?? 0)
        
        countryImage.kf.setImage(with: URL(string: item.image ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
    }
    
}
