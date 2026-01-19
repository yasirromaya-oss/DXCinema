//
//  GenreChildCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsActorsCollectionViewCell: UICollectionViewCell , SeriesDetailsActorsCellView{
    var presenter: SeriesDetailsPresenterProtocol?
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.clipsToBounds = true
        view.layer.cornerRadius = 9
        return view
    }()
    
    let actorImage: ImageViewWithGradient = {
        let imageView = ImageViewWithGradient(frame: .zero)
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    let actorName: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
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
        
        
        addSubview(posterCardView)
        posterCardView.addSubview(actorImage)
        posterCardView.addSubview(actorName)
        
        posterCardView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        actorImage.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        actorName.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(2)
        }
    }
    
    func configure(viewModel: SeriesDetailsActorsViewModel) {
        presenter = viewModel.presenter
        
        actorName.text = viewModel.name
        actorImage.kf.setImage(with: URL(string: viewModel.image),placeholder:#imageLiteral(resourceName: "actor_placeholder.jpg") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
    }
        
}
