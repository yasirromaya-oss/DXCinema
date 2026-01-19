//
//  PropertiesTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsChildsTablViewCell: UITableViewCell,SeriesDetailsChildsCellView {
    var presenter: SeriesDetailsPresenterProtocol?
    
    
    
    let separateHLineView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.layer.cornerRadius = 0.5
        view.layer.masksToBounds = true
        return view
    }()
    
    let seasonsLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Seasons".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let episodesLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Episodes".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    var seasonsCollection: UICollectionView!
    
    var episodesCollection: UICollectionView!
    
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
        
        setSeasonsCollectionView()
        setEpisodesCollectionView()
        
        self.contentView.addSubview(separateHLineView)
        self.contentView.addSubview(seasonsLabel)
        self.contentView.addSubview(seasonsCollection)
        self.contentView.addSubview(episodesLabel)
        self.contentView.addSubview(episodesCollection)
        
        
        separateHLineView.snp.makeConstraints { (make) in
            make.top.equalToSuperview().inset(12)
            make.leading.trailing.equalToSuperview().inset(40)
            make.bottom.equalTo(seasonsLabel.snp.top).inset(-12)
            make.height.equalTo(1)
        }
        
        seasonsLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(seasonsCollection.snp.top)
            make.height.equalTo(30)
        }
        
        seasonsCollection.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(episodesLabel.snp.top).inset(-12)
            make.height.equalTo(35)
        }
        
        episodesLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(episodesCollection.snp.top)
            make.height.equalTo(30)
        }
        
        episodesCollection.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(12)
            make.height.equalTo(165)
        }
        
    }
    
    private func setSeasonsCollectionView(){
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.itemSize = CGSize(width: 100, height: 130)
        
        layout.scrollDirection = .horizontal
        
        seasonsCollection = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        seasonsCollection.register(SeriesDetailsSeasonsCollectionViewCell.self, forCellWithReuseIdentifier: "SeriesDetailsSeasonsCollectionViewCell")
        
        seasonsCollection.backgroundColor = .clear
        seasonsCollection.showsHorizontalScrollIndicator = false
        seasonsCollection.showsVerticalScrollIndicator = false
        
        seasonsCollection.delegate = self
        seasonsCollection.dataSource = self
    }
    
    private func setEpisodesCollectionView(){
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.itemSize = CGSize(width: 100, height: 150)
        
        layout.scrollDirection = .horizontal
        
        episodesCollection = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        episodesCollection.register(SeriesDetailsEpisodesCollectionViewCell.self, forCellWithReuseIdentifier: "SeriesDetailsEpisodesCollectionViewCell")
        
        episodesCollection.backgroundColor = .clear
        episodesCollection.showsHorizontalScrollIndicator = false
        episodesCollection.showsVerticalScrollIndicator = false
        
        episodesCollection.delegate = self
        episodesCollection.dataSource = self
    }
    
    func configure(viewModel: SeriesDetailsChildsViewModel) {
        presenter = viewModel.presenter
        seasonsCollection.reloadData()
        episodesCollection.reloadData()
    }
    
    
}

extension SeriesDetailsChildsTablViewCell : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView {
        case seasonsCollection:
            return presenter?.numberOfSeasons ?? 0
        case episodesCollection:
            return presenter?.numberOfEpisodes ?? 0
        default:
            return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        switch collectionView {
        case seasonsCollection:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SeriesDetailsSeasonsCollectionViewCell", for: indexPath) as! SeriesDetailsSeasonsCollectionViewCell
            
            presenter?.seasonsConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        case episodesCollection:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SeriesDetailsEpisodesCollectionViewCell", for: indexPath) as! SeriesDetailsEpisodesCollectionViewCell
            
            presenter?.episodesConfigure(cell: cell, indexPath: indexPath)
            
            return cell
        default:
            return UICollectionViewCell()
        }
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch collectionView {
        case seasonsCollection:
            presenter?.seasonCellDidClicked(indexPath: indexPath)
        case episodesCollection:
            presenter?.episodeCellDidClicked(indexPath: indexPath)
        default:
            break
        }
    }
}

extension SeriesDetailsChildsTablViewCell: UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        if collectionView ==  seasonsCollection{
            return CGSize(width: 100 , height: 30)
        }else{
            return CGSize(width: 120 , height: 160)
        }
    }
    
}
