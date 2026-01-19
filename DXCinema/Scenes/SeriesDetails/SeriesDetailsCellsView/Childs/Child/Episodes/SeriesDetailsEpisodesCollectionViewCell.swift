//
//  SeriesDetailsEpisodesCollectionViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 10/17/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class SeriesDetailsEpisodesCollectionViewCell: UICollectionViewCell, SeriesDetailsEpisodesCellView{
    var presenter: SeriesDetailsPresenterProtocol?
    var indexPath:IndexPath?
        
    let episodeImage: UIImageView = {
        let imageView = UIImageView(frame: .zero)
        imageView.contentMode = .scaleAspectFill
        imageView.layer.cornerRadius = 9
        imageView.layer.masksToBounds = true
        return imageView
    }()
    
    let coverEpisodeImage : UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.alpha = 0.5
        view.layer.cornerRadius = 9
        view.layer.masksToBounds = true
        return view
    }()
    
    let episodePlayImage: UIImageView = {
        let imageView = UIImageView(frame: .zero)
        imageView.image = #imageLiteral(resourceName: "play.png")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    let episodeName: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let episodeRuntime: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    lazy var downloadButton : UIButton = {
        let button = UIButton()
        button.setImage( #imageLiteral(resourceName: "cdownload.png") , for: .normal)
        if !isIQ {
            button.isHidden = true
        }
        button.addTarget(self, action: #selector(SeriesDetailsEpisodesCollectionViewCell.dwonloadAction(_:)), for: .touchUpInside)
        return button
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
        
        
        contentView.addSubview(episodeImage)
        contentView.addSubview(coverEpisodeImage)
        contentView.addSubview(episodeName)
        contentView.addSubview(episodePlayImage)
        contentView.addSubview(episodeRuntime)
        contentView.addSubview(downloadButton)
        
        episodeImage.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        coverEpisodeImage.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        episodeName.snp.makeConstraints { (make) in
            make.leading.trailing.top.equalToSuperview().inset(4)
        }
        
        episodePlayImage.snp.makeConstraints { (make) in
            make.center.equalToSuperview()
            make.height.width.equalTo(30)
        }
        
        episodeRuntime.snp.makeConstraints { (make) in
            make.leading.bottom.equalToSuperview().inset(4)
            make.trailing.equalTo(downloadButton.snp.leading).inset(4)
        }
        
        downloadButton.snp.makeConstraints { (make) in
            make.trailing.bottom.equalToSuperview().inset(4)
            make.height.width.equalTo(30)
        }
    }
    
    func configure(viewModel: SeriesDetailsEpisodesViewModel) {
        presenter = viewModel.presenter
        indexPath = viewModel.indexPath
        episodeName.text = viewModel.name
        episodeRuntime.text = viewModel.runtime.runtimeFormat()
        episodePlayImage.image = viewModel.isSelected ? #imageLiteral(resourceName: "played.png") : #imageLiteral(resourceName: "play.png")
        episodeImage.kf.setImage(with: URL(string: viewModel.image), options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
    }
    
    @objc func dwonloadAction(_ sender:UIButton){
        if let indexPath = indexPath {
            presenter?.downloadButtonDidClicked(indexPath: indexPath)
        }
    }
}
