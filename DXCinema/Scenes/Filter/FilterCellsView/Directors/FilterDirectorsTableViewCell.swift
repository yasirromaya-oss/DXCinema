//
//  DirectorsTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class DirectorsDynamicCollectionView: UICollectionView {
   override func layoutSubviews() {
   super.layoutSubviews()
   if !__CGSizeEqualToSize(bounds.size, self.intrinsicContentSize) {
      self.invalidateIntrinsicContentSize()
   }
 }

   override var intrinsicContentSize: CGSize {
     return collectionViewLayout.collectionViewContentSize
   }
}

class FilterDirectorsTableViewCell: UITableViewCell,FilterDirectorsCellView {
    var presenter: FilterPresenterProtocol?
    
    var collectionItems: DirectorsDynamicCollectionView!
    var datum = [Property]()
    var selectedPosition = -1
    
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
        
        let layout = AlignedCollectionViewFlowLayout()

        layout.horizontalAlignment = .left
        layout.verticalAlignment = .top
        
        layout.minimumLineSpacing = 5
        layout.minimumInteritemSpacing = 5
        
        layout.scrollDirection = .vertical
        
        
        collectionItems = DirectorsDynamicCollectionView(frame: self.frame, collectionViewLayout: layout)
        
        
        collectionItems.register(FilterDirectorsCollectionViewCell.self, forCellWithReuseIdentifier: "FilterDirectorsCollectionViewCell")
        
        collectionItems.backgroundColor = .clear
        collectionItems.showsHorizontalScrollIndicator = false
        collectionItems.showsVerticalScrollIndicator = false
        collectionItems.allowsMultipleSelection = true
        
        self.contentView.addSubview(collectionItems)
        
        collectionItems.delegate = self
        collectionItems.dataSource = self
        
        collectionItems.snp.makeConstraints { (make) in
            make.leading.bottom.top.trailing.equalToSuperview().inset(8)
        }
    }
    
    func configure(viewModel: FilterDirectorsViewModel) {
        presenter = viewModel.presenter
        selectedPosition =  viewModel.selectedPosition
        self.datum = viewModel.datum
    }
    
    func getSelectedIndexPaths() -> [IndexPath]? {
        return collectionItems.indexPathsForSelectedItems
    }
    
}

extension FilterDirectorsTableViewCell : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return datum.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FilterDirectorsCollectionViewCell", for: indexPath) as! FilterDirectorsCollectionViewCell
        
        let item = datum[indexPath.row]
        
        let viewModel = FilterDirectorsChildViewModel(index: indexPath.row, title: item.name ?? "", isSelected: indexPath.row == selectedPosition ? true : false)
        
        cell.configure(viewModel: viewModel)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter?.directorsCellDidClicked(indexPath: indexPath)
    }
}

extension FilterDirectorsTableViewCell: UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        let label = UILabel(frame: CGRect.zero)
        label.text = datum[indexPath.row].name
        label.sizeToFit()
        return label.frame.size
    }
    
}

