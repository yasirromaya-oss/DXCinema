//
//  RelatedTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsRelatedTableViewCell: UITableViewCell, SeriesDetailsRelatedCellView {
    var presenter: SeriesDetailsPresenterProtocol?
    
    let separateHLineView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.layer.cornerRadius = 0.5
        view.layer.masksToBounds = true
        return view
    }()
    
    let relatedLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Related".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    var relatedCollection: UICollectionView!
    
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
        
        setActorCollectionView()
        
        self.contentView.addSubview(separateHLineView)
        self.contentView.addSubview(relatedLabel)
        self.contentView.addSubview(relatedCollection)
        
        separateHLineView.snp.makeConstraints { (make) in
            make.top.equalToSuperview().inset(8)
            make.leading.trailing.equalToSuperview().inset(40)
            make.bottom.equalTo(relatedLabel.snp.top).inset(-12)
            make.height.equalTo(1)
        }
        
        relatedLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(relatedCollection.snp.top)
        }
        
        relatedCollection.snp.makeConstraints { (make) in
            make.leading.trailing.bottom.equalToSuperview().inset(12)
        }
    }
    
    private func setActorCollectionView(){
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.scrollDirection = .horizontal
        
        relatedCollection = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        relatedCollection.register(SeriesDetailsRelatedChildCollectionViewCell.self, forCellWithReuseIdentifier: "SeriesDetailsRelatedChildCollectionViewCell")
        
        relatedCollection.backgroundColor = .clear
        relatedCollection.showsHorizontalScrollIndicator = false
        relatedCollection.showsVerticalScrollIndicator = false
        
        relatedCollection.delegate = self
        relatedCollection.dataSource = self
    }
    
    func configure(viewModel: SeriesDetailsRelatedViewModel) {
        presenter = viewModel.presenter
        relatedCollection.reloadData()
    }
    
    
}

extension SeriesDetailsRelatedTableViewCell : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter?.numberOfRelated ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SeriesDetailsRelatedChildCollectionViewCell", for: indexPath) as! SeriesDetailsRelatedChildCollectionViewCell
        
        presenter?.relatedChildConfigure(cell: cell, indexPath: indexPath)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter?.relatedChildCellDidClicked(indexPath: indexPath)
    }
    
}

extension SeriesDetailsRelatedTableViewCell : UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        let cardWidth = 145.0
        let cardHeight = cardWidth * 1.4
        return CGSize(width: cardWidth , height: cardHeight)
    }
    
}
