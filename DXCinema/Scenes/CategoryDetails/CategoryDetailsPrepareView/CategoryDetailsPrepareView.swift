//
//  DownloadView.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 7/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class CategoryDetailsPrepareView: UIView, CategoryDetailsPrepareViewProtocol {
    var delegate: CategoryDetailsPrepareViewDelegate?
    
    let activityIndictor: UIActivityIndicatorView = {
        let activityIndictor = UIActivityIndicatorView(style: .white)
        return activityIndictor
    }()
    
    let title: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let subTitle: UITextView = {
        let textView = UITextView()
        textView.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        textView.font = labelTextSizes.subheadFont
        textView.isSelectable = false
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.sizeToFit()
        return textView
    }()
    
    let actionButton : UIButton = {
        let button = UIButton()
        
        button.setTitleColor( #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1) , for: .normal)
        button.setTitle("Retry".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.subheadFont
        button.addTarget(self, action: #selector(CategoryDetailsPrepareView.actionButtonRun(_:)), for: .touchUpInside)
        
        button.layer.borderWidth = 1
        button.layer.borderColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        button.layer.cornerRadius = 4
        button.layer.masksToBounds = true
        
        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
        
        
        return button
    }()
    
    let viewItemsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    override init(frame: CGRect) {
        super.init(frame : frame)
        createView()
    }
    
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        createView()
    }
    
    
    func createView(){
        self.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        
        self.addSubview(viewItemsStackView)
        
        
        viewItemsStackView.addArrangedSubview(activityIndictor)
        viewItemsStackView.addArrangedSubview(title)
        viewItemsStackView.addArrangedSubview(subTitle)
        viewItemsStackView.addArrangedSubview(actionButton)
        
        viewItemsStackView.snp.makeConstraints { (make) in
            make.centerX.centerY.equalToSuperview()
        }
        
        actionButton.snp.makeConstraints { (make) in
            make.height.equalTo(20)
            make.width.equalTo(80)
        }
        
        viewItemsStackView.arrangedSubviews[0].isHidden = true
        viewItemsStackView.arrangedSubviews[1].isHidden = true
        viewItemsStackView.arrangedSubviews[2].isHidden = true
        viewItemsStackView.arrangedSubviews[3].isHidden = true
        
    }
    
    
    func showLoading() {
        
        activityIndictor.startAnimating()
        title.text = "Loading".localized()
        
        viewItemsStackView.arrangedSubviews[0].isHidden = false
        viewItemsStackView.arrangedSubviews[1].isHidden = false
        viewItemsStackView.arrangedSubviews[2].isHidden = true
        viewItemsStackView.arrangedSubviews[3].isHidden = true
        
       
    }
    
    func showError(title: String, subTitle: String) {
        activityIndictor.stopAnimating()
        self.title.text = title
        self.subTitle.text = subTitle
        
        viewItemsStackView.arrangedSubviews[0].isHidden = true
        viewItemsStackView.arrangedSubviews[1].isHidden = false
        viewItemsStackView.arrangedSubviews[2].isHidden = false
        viewItemsStackView.arrangedSubviews[3].isHidden = false
        self.subTitle.sizeToFit()
        
    
    }
    
    func showMessage(title: String, subTitle: String) {
        
        activityIndictor.stopAnimating()
        self.title.text = title
        self.subTitle.text = subTitle
        
        viewItemsStackView.arrangedSubviews[0].isHidden = true
        viewItemsStackView.arrangedSubviews[1].isHidden = false
        viewItemsStackView.arrangedSubviews[2].isHidden = false
        viewItemsStackView.arrangedSubviews[3].isHidden = true
        
        self.subTitle.sizeToFit()
        
        
        
        
        
    }
    
    @objc func actionButtonRun(_ sender: UIButton){
        delegate?.actionRetry()
    }
    
}
