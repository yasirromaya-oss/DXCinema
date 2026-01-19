//
//  DownloadView.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 7/29/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class DownloadView: UIView {
    
    var downloadViewProtocol:DownloadViewProtocol?
    
    var selectedQuailty = 0
    var isSubtitle = true
    
    let blurEffectView : UIVisualEffectView = {
        let blurEffectView = UIVisualEffectView(effect: UIBlurEffect(style: UIBlurEffect.Style.dark))
        return blurEffectView
    }()
    
    let cardView : UIView = {
        let cardView = UIView()
        cardView.layer.cornerRadius = 9
        cardView.layer.masksToBounds = true
        cardView.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        return cardView
    }()
    
    let titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.text = locale ?? "ar" == "en" ?  "Download" : "تنزيل"
        label.textAlignment = .center
        return label
    }()
    
    let qualityLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = locale ?? "ar" == "en" ?  "Quality" : "الجودة"
        return label
    }()
    
    let subtitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = locale ?? "ar" == "en" ?  "Subtitle" : "الترجمة"
        return label
    }()
    
    var qaulitySegmentedControl : UISegmentedControl?
    
    let subtitleSwitch : UISwitch = {
        let switchButton = UISwitch()
        switchButton.setOn(true, animated: false)
        switchButton.onTintColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        switchButton.addTarget(self, action: #selector(DownloadView.subtitleSwitchValueChanged(_:)), for: .valueChanged)
        return switchButton
    }()
    
    let subtitleControllStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    let doneButton : UIButton = {
        let button = UIButton()
        let buttonTitle = locale ?? "ar" == "en" ? "Done" : "تم"
        button.setTitle(buttonTitle, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self, action: #selector(DownloadView.doneSetting(_:)), for: .touchUpInside)
        
        button.backgroundColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        button.layer.cornerRadius = 9
        button.layer.masksToBounds = true
        
        return button
    }()
    
    let closeButton : UIButton = {
        let button = UIButton()
        let buttonTitle = locale ?? "ar" == "en" ? "Close" : "الغاء"
        button.setTitle(buttonTitle, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.addTarget(self, action: #selector(DownloadView.closeDownloadView(_:)), for: .touchUpInside)
        
        button.backgroundColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        button.layer.cornerRadius = 9
        button.layer.masksToBounds = true
        
        return button
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame : frame)
        self.backgroundColor = .clear
        createView()
    }
    
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.backgroundColor = .clear
        createView()
    }
    
    
    func createView(){
        
        self.addSubview(blurEffectView)
        
        blurEffectView.snp.makeConstraints { (make) in
            make.leading.top.bottom.trailing.equalToSuperview()
        }
        
        self.addSubview(cardView)
        
        cardView.snp.makeConstraints { (make) in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview()
        }
        
        cardView.addSubview(titleLabel)
        
        
        titleLabel.snp.makeConstraints { (make) in
            make.leading.trailing.top.equalToSuperview().inset(8)
        }
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        blurEffectView.addGestureRecognizer(tap)
        
        
    }
    
    func createContentControl(_ items:[String], selectedIndex:Int, isSubtitle:Bool) {
        
        qaulitySegmentedControl = UISegmentedControl(items: items)
        qaulitySegmentedControl?.tintColor = UIColor(named: "colorAccent")
        qaulitySegmentedControl?.selectedSegmentIndex = selectedIndex
        qaulitySegmentedControl?.addTarget(self, action: #selector(DownloadView.segmentedControlQaulitiesValueChanged(_:)), for: .valueChanged)
        
        cardView.addSubview(qaulitySegmentedControl!)
        cardView.addSubview(doneButton)
        cardView.addSubview(closeButton)
        
        qaulitySegmentedControl?.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.leading.trailing.equalToSuperview().inset(4)
        }
        
        if isSubtitle {
            subtitleControllStackView.addArrangedSubview(subtitleLabel)
            subtitleControllStackView.addArrangedSubview(subtitleSwitch)

            cardView.addSubview(subtitleControllStackView)

            subtitleControllStackView.snp.makeConstraints { make in
                make.top.equalTo(qaulitySegmentedControl!.snp.bottom).offset(16)
                make.leading.trailing.equalToSuperview().inset(8)
            }

            doneButton.snp.makeConstraints { make in
                make.top.equalTo(subtitleControllStackView.snp.bottom).offset(16)
                make.leading.trailing.equalToSuperview().inset(8)
            }

        }else{
            doneButton.snp.makeConstraints { make in
                make.top.equalTo(qaulitySegmentedControl!.snp.bottom).offset(16)
                make.leading.trailing.equalToSuperview().inset(8)
            }
        }


        closeButton.snp.makeConstraints { make in
            make.top.equalTo(doneButton.snp.bottom).offset(8)
            make.centerX.equalToSuperview()
            make.leading.trailing.bottom.equalToSuperview().inset(8)
        }
        
        
    }
    
    @objc func segmentedControlQaulitiesValueChanged(_ sender: UISegmentedControl){
        selectedQuailty = sender.selectedSegmentIndex
    }
    
    @objc func subtitleSwitchValueChanged(_ sender: UISwitch){
        isSubtitle = sender.isOn
    }
    
    @objc func doneSetting(_ sender: UIButton){
        downloadViewProtocol?.downloadSetting(qualityIndex: selectedQuailty, isSubtitle: isSubtitle)
        downloadViewProtocol?.dismissDownloadView()
    }
    
    @objc func closeDownloadView(_ sender: UIButton){
        downloadViewProtocol?.dismissDownloadView()
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        downloadViewProtocol?.dismissDownloadView()
    }
    
}
