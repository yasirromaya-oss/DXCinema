//
//  SliderView.swift
//  DXCinemaMusic
//
//  Created by Yasir N.Ramaya on 9/7/19.
//  Copyright © 2019 DXCinema. All rights reserved.
//

import UIKit
import Kingfisher

class SliderView: UIView {
    
    let sliderImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.layer.cornerRadius = 10
        image.layer.masksToBounds = true
        return image
    }()
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        createView()
    }
    
    private func createView(){
        self.backgroundColor = .clear
        
        self.addSubview(sliderImage)
        
        sliderImage.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
    }
    
    func configure(imageUrl: String) {
        sliderImage.kf.setImage(with: URL(string: imageUrl) ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
}
