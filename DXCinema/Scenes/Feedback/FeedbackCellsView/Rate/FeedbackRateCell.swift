//
//  FeedbackPosterCell.swift
//  RateCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class FeedbackRateCell: UITableViewCell, FeedbackRateCellView {
    
    var rate = 3.5
    
    let posterCardView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let separateHLineView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.layer.cornerRadius = 0.5
        view.layer.masksToBounds = true
        return view
    }()
    
    let posterTitle: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        label.textAlignment = .center
        return label
    }()
    
    let posterRateView : SimpleStarRatingView = {
        let view = SimpleStarRatingView()
        view.backgroundColor = .clear
        view.clipsToBounds = true
        view.rating = 3.5
        view.layer.cornerRadius = 9
        return view
    }()
    
    let posterMessageHint: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let posterMessage: UITextView = {
        let textView = UITextView()
        textView.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        textView.font = labelTextSizes.headlineFont
        textView.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        textView.isScrollEnabled = true
        textView.showsVerticalScrollIndicator = true
        textView.showsHorizontalScrollIndicator = false
        textView.bounces = false
        textView.clipsToBounds = true
        textView.layer.cornerRadius = 9
        return textView
    }()
    
    lazy var actionButton : UIButton = {
        let button = UIButton()
        
        button.setTitleColor( #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        button.setTitle("Send".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.headlineFont

        button.clipsToBounds = true
        button.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        button.layer.cornerRadius = 9
        button.layer.masksToBounds = true

        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
    
        return button
    }()
    
    let posterAlert: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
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
        contentView.addSubview(posterCardView)
        
        posterCardView.addSubview(separateHLineView)
        posterCardView.addSubview(posterTitle)
        posterCardView.addSubview(posterRateView)
        posterCardView.addSubview(posterMessageHint)
        posterCardView.addSubview(posterMessage)
        posterCardView.addSubview(posterAlert)
        
        contentView.addSubview(actionButton)
        
        posterCardView.snp.makeConstraints { (make) in
            make.leading.trailing.top.equalToSuperview().inset(12)
        }
        
        separateHLineView.snp.makeConstraints { (make) in
            make.top.equalToSuperview().inset(8)
            make.leading.trailing.equalToSuperview().inset(40)
            make.height.equalTo(1)
        }
        
        posterTitle.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(8)
            make.top.equalTo(separateHLineView.snp.bottom).offset(8)
            make.height.equalTo(30)
        }
        
        posterRateView.snp.makeConstraints { (make) in
            make.centerX.equalToSuperview()
            make.top.equalTo(posterTitle.snp.bottom).offset(12)
            make.height.equalTo(50)
        }
        
        posterMessageHint.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(8)
            make.top.equalTo(posterRateView.snp.bottom).offset(8)
            make.height.equalTo(20)
        }
        
        posterMessage.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview()
            make.top.equalTo(posterMessageHint.snp.bottom).offset(2)
            make.height.equalTo(100)
        }
        
        posterAlert.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(8)
            make.top.equalTo(posterMessage.snp.bottom).offset(2)
        }
        
        actionButton.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(12)
            make.top.equalTo(posterCardView.snp.bottom).offset(4)
        }
        
        
        posterRateView.didFinishTouching = { [weak self] rating in
            self?.rate = rating
        }
       
    }
    
    
    func configure(viewModel: FeedbackRateViewModel) {
      
        posterTitle.text = viewModel.title
        posterMessageHint.text = viewModel.messageHint
        posterAlert.text = viewModel.alert
        
    }
    

    
}
