//
//  CategoryHeaderView.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 9/10/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import Foundation
import UIKit

class CategoryHeaderView: UICollectionReusableView, CategoryHeaderCellView {
    
    var presenter: CategoryPresenterProtocol?
    var collectionItems: UICollectionView!
    
    let genreLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.text = "Genre".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let countriesLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.text = "Countries".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = .clear
        createView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func createView(){
        self.backgroundColor = .clear
        self.frame.size.height = 80
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.itemSize = CGSize(width: 120, height: 30)
        
        layout.scrollDirection = .horizontal
        
        collectionItems = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        collectionItems.register(CategoryGenreCollectionViewCell.self, forCellWithReuseIdentifier: "CategoryGenreCollectionViewCell")
        
        collectionItems.backgroundColor = .clear
        collectionItems.showsHorizontalScrollIndicator = false
        collectionItems.showsVerticalScrollIndicator = false
        
        self.addSubview(genreLabel)
        self.addSubview(collectionItems)
        self.addSubview(countriesLabel)
        
        collectionItems.delegate = self
        collectionItems.dataSource = self
        
        genreLabel.snp.makeConstraints { (make) in
            make.top.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(8)
            make.bottom.equalTo(collectionItems.snp.top)
            make.height.equalTo(30)
        }
        
        collectionItems.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(countriesLabel.snp.top)
            make.height.equalTo(40)
        }
        
        countriesLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(8)
            make.bottom.equalToSuperview()
            make.height.equalTo(30)
        }
    }
    
    func configure(viewModel: CategoryHeaderViewModel) {
        self.presenter = viewModel.presenter
        self.collectionItems.reloadData()
    }
}

extension CategoryHeaderView : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter?.numberOfGenre ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryGenreCollectionViewCell", for: indexPath) as! CategoryGenreCollectionViewCell
        
        presenter?.genreConfigure(cell: cell, indexPath: indexPath)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter?.genreCellDidClicked(indexPath: indexPath)
    }
}
