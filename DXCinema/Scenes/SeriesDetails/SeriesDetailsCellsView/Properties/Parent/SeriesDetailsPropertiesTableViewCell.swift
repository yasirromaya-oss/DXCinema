//
//  PropertiesTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsPropertiesTableViewCell: UITableViewCell, SeriesDetailsPropertiesCellView {
    var presenter: SeriesDetailsPresenterProtocol?
    var series:Series?
    
    let separateHLineView : UIView = {
        let view = UIView()
        view.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        view.layer.cornerRadius = 0.5
        view.layer.masksToBounds = true
        return view
    }()
    
    let actorsLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Actors".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    var actorsCollection: UICollectionView!
    
    let moreDetailsLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "More Details".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let moreDetailsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .top
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    let countriesLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.numberOfLines = 3
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let writersLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.numberOfLines = 3
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let studiosLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.numberOfLines = 3
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    let directorsLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.numberOfLines = 3
        label.font = labelTextSizes.subheadFont
        return label
    }()
    
    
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
        self.contentView.addSubview(actorsLabel)
        self.contentView.addSubview(actorsCollection)
        self.contentView.addSubview(moreDetailsLabel)
        self.contentView.addSubview(moreDetailsStackView)
        
        moreDetailsStackView.addArrangedSubview(writersLabel)
        moreDetailsStackView.addArrangedSubview(directorsLabel)
        moreDetailsStackView.addArrangedSubview(countriesLabel)
        moreDetailsStackView.addArrangedSubview(studiosLabel)
        
        
        separateHLineView.snp.makeConstraints { (make) in
            make.top.equalToSuperview().inset(12)
            make.leading.trailing.equalToSuperview().inset(40)
            make.bottom.equalTo(actorsLabel.snp.top).inset(-12)
            make.height.equalTo(1)
        }
        
        actorsLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(actorsCollection.snp.top)
        }
        
        actorsCollection.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(moreDetailsLabel.snp.top).inset(-21)
            make.height.equalTo(135)
        }
        
        moreDetailsLabel.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(12)
            make.bottom.equalTo(moreDetailsStackView.snp.top).inset(-8)
        }
        
        moreDetailsStackView.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(16)
            make.bottom.equalToSuperview()
        }
        
    }
    
    private func setActorCollectionView(){
        let layout: UICollectionViewFlowLayout = UICollectionViewFlowLayout()
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        
        layout.itemSize = CGSize(width: 100, height: 130)
        
        layout.scrollDirection = .horizontal
        
        actorsCollection = UICollectionView(frame: self.frame, collectionViewLayout: layout)
        
        actorsCollection.register(SeriesDetailsActorsCollectionViewCell.self, forCellWithReuseIdentifier: "SeriesDetailsActorsCollectionViewCell")
        
        actorsCollection.backgroundColor = .clear
        actorsCollection.showsHorizontalScrollIndicator = false
        actorsCollection.showsVerticalScrollIndicator = false
        
        actorsCollection.delegate = self
        actorsCollection.dataSource = self
    }
    
    func configure(viewModel: SeriesDetailsPropertiesViewModel) {
        presenter = viewModel.presenter
        series = viewModel.series
        
        if propertyFormat(property: series?.countries) != "N/A" {
            countriesLabel.text = "Countries".localized() + ": " + propertyFormat(property: series?.countries)
        }
        
        if propertyFormat(property: series?.writers) != "N/A" {
            writersLabel.text = "Writers".localized() + ": " + propertyFormat(property: series?.writers)
        }
        
        if propertyFormat(property: series?.productions) != "N/A" {
            studiosLabel.text = "Productions".localized() + ": " + propertyFormat(property: series?.productions)
        }
        
        if propertyFormat(property: series?.directors) != "N/A" {
            directorsLabel.text = "Directors".localized() + ": " + propertyFormat(property: series?.directors)
        }
        
        actorsCollection.reloadData()
    }
    
    
}

extension SeriesDetailsPropertiesTableViewCell : UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter?.numberOfActors ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SeriesDetailsActorsCollectionViewCell", for: indexPath) as! SeriesDetailsActorsCollectionViewCell
        
        presenter?.actorsConfigure(cell: cell, indexPath: indexPath)
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        presenter?.actorsCellDidClicked(indexPath: indexPath)
    }
}

extension SeriesDetailsPropertiesTableViewCell  {
    func propertyFormat(property: [Property]?) -> String{
        var titleArr = [String]()
        
        if let items = property {
            for item in items {
                titleArr.append(item.name ?? "")
            }
        }
        
        let one = titleArr.description.replacingOccurrences(of: "[", with: "")
        let two = one.replacingOccurrences(of: "]", with: "")
        
        let three = two.replacingOccurrences(of: "\"", with: "")
        
        return three
    }
}
