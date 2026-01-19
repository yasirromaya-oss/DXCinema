//
//  HomeTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/26/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class HomeCollectionCell: UITableViewCell,HomeCollectionCellView {
    
    var presenter: HomePresenterProtocol?
    var rowIndexPath:IndexPath?
    var datum = [Post]()
    
    
    let collectionLabel: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.titleFont
        return label
    }()
    
    
    var collectionItems: UICollectionView!
    
    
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
        
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.itemSize = CGSize(width: 160, height: 230)
        
        layout.scrollDirection = .horizontal

        collectionItems = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        collectionItems.register(HomePosterCollectionViewCell.self, forCellWithReuseIdentifier: "HomePosterCollectionViewCell")
        
        collectionItems.backgroundColor = .clear
        collectionItems.showsHorizontalScrollIndicator = false
        collectionItems.showsVerticalScrollIndicator = false
        
        self.contentView.addSubview(collectionLabel)
        self.contentView.addSubview(collectionItems)
        
        collectionItems.delegate = self
        collectionItems.dataSource = self
        
        collectionLabel.snp.makeConstraints { (make) in
            make.leading.top.trailing.equalToSuperview().inset(8)
        }
        
        collectionItems.snp.makeConstraints { (make) in
            make.leading.bottom.trailing.equalToSuperview().inset(12)
            make.top.equalTo(collectionLabel.snp.bottom).offset(8)
        }
    }
    
    
    func configure(viewModel: HomeCollectionViewModel) {
        presenter = viewModel.presenter
        rowIndexPath = viewModel.rowIndexPath
        collectionLabel.text = viewModel.title
        
        if let datum = viewModel.datum {
            self.datum = datum
            collectionItems.reloadData()
        }
    }
    
    
    @objc func save(_ sender: UIButton) {
        if isIQ {
            let item = FavoriteRealmModel()
            let myID = sender.tag
            item.id = myID
            item.date = Date()
            print(DBManager.sharedInstance.addData(item: item, id: myID))
        }else{
            let item = FavoriteFakeRealmModel()
            let myID = sender.tag
            item.id = myID
            item.date = Date()
            print(DBManager.sharedInstance.addData(item: item, id: myID))
        }
    }
    
}

extension HomeCollectionCell : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return datum.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomePosterCollectionViewCell", for: indexPath) as! HomePosterCollectionViewCell
        
        let item = datum[indexPath.row]
        
        if isIQ {
            let realmItem = FavoriteRealmModel()
            if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                let model = HomePosterViewModel(isFav: true, datum: item)
                cell.configure(viewModel: model)
            }else{
                let model = HomePosterViewModel(isFav: false, datum: item)
                cell.configure(viewModel: model)
            }
        }else{
            let realmItem = FavoriteFakeRealmModel()
            if DBManager.sharedInstance.checkData(item: realmItem, id: item.postID ?? 0) {
                let model = HomePosterViewModel(isFav: true, datum: item)
                cell.configure(viewModel: model)
            }else{
               let model = HomePosterViewModel(isFav: false, datum: item)
                cell.configure(viewModel: model)
            }
        }
        
        cell.favoriteButton.tag = item.postID ?? 0
        cell.favoriteButton.addTarget(self, action: #selector(self.save(_:)), for: .touchUpInside)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if let rowIndexPath = self.rowIndexPath {
            presenter?.collectionCellDidClicked(rowIndexPath: rowIndexPath, itemIndexPath: indexPath)
        }
    }
}

extension HomeCollectionCell: UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        
        let cardWidth = collectionView.frame.height * 0.7
        let cardHeight = collectionView.frame.height
        
        return CGSize(width: cardWidth , height: cardHeight)
        
    }
    
}
