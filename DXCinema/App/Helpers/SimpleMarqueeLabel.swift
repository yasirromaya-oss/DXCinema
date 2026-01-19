//
//  SimpleMarqueeLabel.swift
//  DXCinema
//
//  Created on 2024.
//  Copyright © 2024 DXCinema. All rights reserved.
//

import UIKit

class SimpleMarqueeLabel: UILabel {
    private var scrollTimer: Timer?
    private var isScrolling = false
    
    override var text: String? {
        didSet {
            DispatchQueue.main.async { [weak self] in
                self?.startScrollingIfNeeded()
            }
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        startScrollingIfNeeded()
    }
    
    private func startScrollingIfNeeded() {
        guard !isScrolling else { return }
        stopScrolling()
        
        guard let text = text, !text.isEmpty, bounds.width > 0 else { return }
        
        // Check if text needs scrolling
        let textSize = (text as NSString).size(withAttributes: [.font: font ?? .systemFont(ofSize: 16)])
        
        if textSize.width > bounds.width {
            startScrolling()
        }
    }
    
    private func startScrolling() {
        guard let text = text, bounds.width > 0 else { return }
        
        isScrolling = true
        
        // Calculate proper duration based on text width and desired speed
        let textSize = (text as NSString).size(withAttributes: [.font: font ?? .systemFont(ofSize: 16)])
        let textWidth = textSize.width
        let visibleWidth = bounds.width
        let scrollDistance = textWidth - visibleWidth + 30 // Add padding for smooth transition
        
        // Speed: 40 points per second (readable speed)
        let speed: CGFloat = 40.0
        let duration = Double(scrollDistance / speed)
        
        // Ensure minimum duration for readability (at least 2.5 seconds)
        let minDuration = 2.5
        let finalDuration = max(duration, minDuration)
        
        // Use transform animation with proper settings
        let animation = CABasicAnimation(keyPath: "transform.translation.x")
        animation.fromValue = 0
        animation.toValue = -scrollDistance
        animation.duration = finalDuration
        animation.repeatCount = .infinity
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        animation.fillMode = .forwards
        animation.isRemovedOnCompletion = false
        
        layer.add(animation, forKey: "marquee")
    }
    
    private func stopScrolling() {
        isScrolling = false
        layer.removeAnimation(forKey: "marquee")
        layer.transform = CATransform3DIdentity
        scrollTimer?.invalidate()
        scrollTimer = nil
    }
    
    override func drawText(in rect: CGRect) {
        // Ensure text is drawn correctly with proper clipping
        clipsToBounds = true
        super.drawText(in: rect)
    }
    
    deinit {
        stopScrolling()
    }
}
