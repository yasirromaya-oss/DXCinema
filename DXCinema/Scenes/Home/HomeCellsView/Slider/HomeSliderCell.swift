//
//  HomeSliderCellTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/9/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class HomeSliderCell: UITableViewCell, HomeSliderCellView  {
    
    var presenter: HomePresenterProtocol?
    var slider = [Slider]()
    
    let sliderView: iCarousel = {
        let view = iCarousel()
        view.backgroundColor = .clear
        view.type = .rotary
        view.contentMode = .scaleAspectFill
        view.isPagingEnabled = true
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        createView()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func createView(){
        self.selectionStyle = .none
        self.backgroundColor = .clear
        
        self.contentView.addSubview(sliderView)
        
        sliderView.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview()
        }
        
        sliderView.delegate = self
        sliderView.dataSource = self
    }
    
    func configure(viewModel: HomeSliderViewModel) {
        presenter = viewModel.presenter
        if let slider = viewModel.slider {
            self.slider = slider
            sliderView.reloadData()
        }
    }
    
    
}

extension HomeSliderCell: iCarouselDelegate, iCarouselDataSource {
    
    func numberOfItems(in carousel: iCarousel) -> Int {
        return slider.count
    }

    func carousel(_ carousel: iCarousel, viewForItemAt index: Int, reusing view: UIView?) -> UIView {

        let item = slider[index]
        
        var sliderView:SliderView?
        

        if view == nil {
            sliderView = SliderView(frame: CGRect(x: 0, y: 0, width: self.frame.width * 0.9, height: self.frame.height * 0.9))
        }else{
            sliderView = view as? SliderView
        }
        
        
        if let url = item.cover {
            sliderView?.configure(imageUrl: url)
        }
        
        return sliderView ?? UIView()
    }

    func carousel(_ carousel: iCarousel, didSelectItemAt index: Int) {
        print("click")
        presenter?.sliderCellDidClicked(index: index)
    }
    
}
