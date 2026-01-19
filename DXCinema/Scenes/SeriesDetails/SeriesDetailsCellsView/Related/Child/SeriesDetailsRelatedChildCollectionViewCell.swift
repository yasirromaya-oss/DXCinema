//
//  GenreChildCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsRelatedChildCollectionViewCell: UICollectionViewCell , SeriesDetailsRelatedChildCellView{
    var presenter: SeriesDetailsPresenterProtocol?
    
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
    
    let posterDetailsView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let posterHeadline: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let posterSubheadView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let posterViewsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    let posterRateStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    
    let posterViewsLabel: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let posterViewsIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_views")
        return imageView
    }()
    
    let posterRateLabel: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let posterRateIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_imdb")
        return imageView
    }()
    
    let favoriteButton: UIButton = {
        let button = UIButton()
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .clear
        createView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func createView(){
        self.backgroundColor = .clear
        
        
        self.addSubview(posterCardView)
        
        posterCardView.addSubview(posterImage)
        posterCardView.addSubview(posterDetailsView)
        posterCardView.addSubview(favoriteButton)
        
        posterDetailsView.addSubview(posterHeadline)
        posterDetailsView.addSubview(posterSubheadView)
        
        posterSubheadView.addSubview(posterRateStackView)
        posterSubheadView.addSubview(posterViewsStackView)
        
        
        posterRateStackView.addArrangedSubview(posterRateIcon)
        posterRateStackView.addArrangedSubview(posterRateLabel)
        
        posterViewsStackView.addArrangedSubview(posterViewsIcon)
        posterViewsStackView.addArrangedSubview(posterViewsLabel)
        
        
        posterCardView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
        
        posterImage.snp.makeConstraints { (make) in
            make.leading.top.trailing.equalToSuperview()
            make.bottom.equalTo(posterDetailsView.snp.top)
        }
        
        
        posterDetailsView.snp.makeConstraints { (make) in
            make.leading.bottom.trailing.equalToSuperview()
            make.height.equalTo(posterCardView.snp.height).multipliedBy(0.2)
        }
        
        posterHeadline.snp.makeConstraints { (make) in
            make.leading.top.trailing.equalToSuperview().inset(4)
            make.bottom.equalTo(posterSubheadView.snp.top)
        }
        
        posterSubheadView.snp.makeConstraints { (make) in
            make.leading.bottom.trailing.equalToSuperview().inset(4)
        }
        
        posterRateStackView.snp.makeConstraints { (make) in
            make.leading.bottom.top.equalToSuperview()
        }
        
        posterViewsStackView.snp.makeConstraints { (make) in
            make.trailing.bottom.top.equalToSuperview()
        }
        
        posterRateIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        posterViewsIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        favoriteButton.snp.makeConstraints { (make) in
            make.trailing.top.equalToSuperview().inset(8)
            make.height.width.equalTo(30)
        }
        
    }
    
    @objc func save(_ sender: UIButton) {
        if isIQ {
            let item = FavoriteRealmModel()
            let myID = sender.tag
            item.id = myID
            item.date = Date()
            print(DBManager.sharedInstance.addData(item: item, id: myID))
        }else{
            let item = FavoriteFakeRealmModel()
            let myID = sender.tag
            item.id = myID
            item.date = Date()
            print(DBManager.sharedInstance.addData(item: item, id: myID))
        }
    }
    
    
    func configure(viewModel: SeriesDetailsRelatedChildViewModel) {
        
        let item = viewModel.datum
        
        posterImage.kf.setImage(with: URL(string: item.poster ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
        posterHeadline.text = item.title ?? ""
        posterRateLabel.text = item.imdbRating ?? ""
        posterViewsLabel.text = item.views?.formatViewsNumber()
        
        let favImage:UIImage = viewModel.isFav == false ? #imageLiteral(resourceName: "ic_heart_outline") : #imageLiteral(resourceName: "ic_heart_filled")
        
        favoriteButton.setImage(favImage, for: .normal)
        favoriteButton.tag = item.postID ?? 0
        favoriteButton.addTarget(self, action: #selector(self.save(_:)), for: .touchUpInside)
    }
    
    
}
