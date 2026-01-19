//
//  SimpleStarRatingView.swift
//  DXCinema
//
//  Created on 2024.
//  Copyright © 2024 DXCinema. All rights reserved.
//

import UIKit

class SimpleStarRatingView: UIView {
    private var starButtons: [UIButton] = []
    var rating: Double = 0.0 {
        didSet {
            updateStars()
        }
    }
    
    var didFinishTouching: ((Double) -> Void)?
    
    private let starSize: CGFloat = 50
    private let starMargin: CGFloat = 5
    private let starColor = #colorLiteral(red: 0.9254901961, green: 0.7882352941, blue: 0.2941176471, alpha: 1)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupStars()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupStars()
    }
    
    private func setupStars() {
        for i in 0..<5 {
            let button = UIButton(type: .custom)
            button.tag = i
            button.setImage(UIImage(systemName: "star"), for: .normal)
            button.setImage(UIImage(systemName: "star.fill"), for: .selected)
            button.tintColor = starColor
            button.addTarget(self, action: #selector(starTapped(_:)), for: .touchUpInside)
            starButtons.append(button)
            addSubview(button)
        }
        updateStars()
    }
    
    @objc private func starTapped(_ sender: UIButton) {
        rating = Double(sender.tag + 1)
        didFinishTouching?(rating)
    }
    
    private func updateStars() {
        let fullStars = Int(rating)
        let hasHalfStar = rating - Double(fullStars) >= 0.5
        
        for (index, button) in starButtons.enumerated() {
            if index < fullStars {
                button.isSelected = true
            } else if index == fullStars && hasHalfStar {
                button.setImage(UIImage(systemName: "star.lefthalf.fill"), for: .normal)
                button.isSelected = false
            } else {
                button.setImage(UIImage(systemName: "star"), for: .normal)
                button.isSelected = false
            }
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let totalWidth = (starSize * 5) + (starMargin * 4)
        var x: CGFloat = (bounds.width - totalWidth) / 2
        
        for button in starButtons {
            button.frame = CGRect(x: x, y: 0, width: starSize, height: starSize)
            x += starSize + starMargin
        }
    }
    
    override var intrinsicContentSize: CGSize {
        let width = (starSize * 5) + (starMargin * 4)
        return CGSize(width: width, height: starSize)
    }
}
