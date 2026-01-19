//
//  HeaderTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class SeriesDetailsHeaderTableViewCell: UITableViewCell, SeriesDetailsHeaderCellView {
    var presenter: SeriesDetailsPresenterProtocol?
    var series:Series?
    var cover:String?
    
    let seriesDetailsView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let seriesDetailsTopView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let seriesDetailsBottomView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let coverImageView : UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.alpha = 0.5
        view.layer.masksToBounds = true
        return view
    }()
    
    let coverImage: ImageViewWithGradient = {
        let imageView = ImageViewWithGradient(frame: .zero)
        imageView.contentMode = .scaleAspectFill
        imageView.layer.masksToBounds = true
        return imageView
    }()
    
    let posterImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.layer.masksToBounds = true
        imageView.layer.cornerRadius = 4
        return imageView
    }()
    
    let seriesMainInfoStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    let seriesTitle: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.titleFont
        label.shadow()
        label.layer.masksToBounds = true
        return label
    }()
    
    let seriesGenre: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.numberOfLines = 2
        label.font = labelTextSizes.subheadFont
        label.shadow()
        return label
    }()
    
    let seriesExtraInfoStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 4
        return stackView
    }()
    
    let seriesDate: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        label.textAlignment = .center
        label.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.layer.borderWidth = 0.5
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 4
        return label
    }()
    
    
    let seriesRated: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        label.textAlignment = .center
        label.layer.borderColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.layer.borderWidth = 0.5
        label.layer.masksToBounds = true
        label.layer.cornerRadius = 4
        return label
    }()
    
    let seriesImdbStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 2
        return stackView
    }()
    
    let seriesImdbIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_imdb")
        return imageView
    }()
    
    let seriesImdb: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        return label
    }()
    
    let seriesViewsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 2
        return stackView
    }()
    
    let seriesViewsIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_views")
        return imageView
    }()
    
    let seriesViews: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        return label
    }()
    
    let seriesDesStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    let seriesDesLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Plot".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let seriesDes: UITextView = {
        let textView = UITextView()
        textView.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        textView.font = labelTextSizes.subheadFont
        textView.backgroundColor = .clear
        textView.isScrollEnabled = true
        textView.showsVerticalScrollIndicator = false
        textView.showsHorizontalScrollIndicator = false
        textView.isEditable = false
        textView.isSelectable = false
        textView.bounces = false
        textView.clipsToBounds = true
        return textView
    }()
    
    let seriesPosterAndActionStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    let seriesActionButtonsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 4
        return stackView
    }()
    
    lazy var trailerButton : UIButton = {
        let button = UIButton()
        button.setTitleColor( #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        button.setTitle("Trailer".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.subheadFont
        button.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        button.layer.cornerRadius = 4
        button.layer.masksToBounds = true
        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
        button.addTarget(self, action: #selector(SeriesDetailsHeaderTableViewCell.trailerAction(_:)), for: .touchUpInside)
        return button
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
        
        contentView.addSubview(seriesDetailsView)
        
        seriesDetailsView.addSubview(seriesDetailsTopView)
        seriesDetailsView.addSubview(seriesDetailsBottomView)
        
        // Top
        seriesDetailsTopView.addSubview(coverImage)
        seriesDetailsTopView.addSubview(coverImageView)
        seriesDetailsTopView.addSubview(seriesMainInfoStackView)
        
        // Main
        seriesMainInfoStackView.addArrangedSubview(seriesTitle)
        seriesMainInfoStackView.addArrangedSubview(seriesGenre)
        seriesMainInfoStackView.addArrangedSubview(seriesExtraInfoStackView)
        
        // Extra
        seriesExtraInfoStackView.addArrangedSubview(seriesDate)
        seriesExtraInfoStackView.addArrangedSubview(seriesRated)
        seriesExtraInfoStackView.addArrangedSubview(seriesImdbStackView)
        seriesExtraInfoStackView.addArrangedSubview(seriesViewsStackView)
        
        // Imdb
        seriesImdbStackView.addArrangedSubview(seriesImdbIcon)
        seriesImdbStackView.addArrangedSubview(seriesImdb)
        
        // View
        seriesViewsStackView.addArrangedSubview(seriesViewsIcon)
        seriesViewsStackView.addArrangedSubview(seriesViews)
        
        // Bottom
        seriesDetailsBottomView.addSubview(seriesPosterAndActionStackView)
        seriesDetailsBottomView.addSubview(seriesDesStackView)
        
        // Poster And Actions
        seriesPosterAndActionStackView.addArrangedSubview(posterImage)
        seriesPosterAndActionStackView.addArrangedSubview(seriesActionButtonsStackView)
        
        // Button
        seriesActionButtonsStackView.addArrangedSubview(trailerButton)
        
        // Des
        seriesDesStackView.addArrangedSubview(seriesDesLabel)
        seriesDesStackView.addArrangedSubview(seriesDes)
        
        
        // Snp
        seriesDetailsView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        seriesDetailsTopView.snp.makeConstraints { (make) in
            make.leading.top.trailing.equalToSuperview()
        }
        
        seriesDetailsBottomView.snp.makeConstraints { (make) in
            make.leading.bottom.trailing.equalToSuperview()
            make.top.equalTo(seriesDetailsTopView.snp.bottom)
        }
        
        // Top
        coverImageView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        coverImage.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        seriesMainInfoStackView.snp.makeConstraints { (make) in
            make.bottom.trailing.equalToSuperview()
            make.leading.equalToSuperview().inset(132)
        }
        
        seriesDate.snp.makeConstraints { (make) in
            make.height.equalTo(15)
        }
        
        seriesRated.snp.makeConstraints { (make) in
            make.height.equalTo(15)
        }
        
        seriesImdbIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        seriesViewsIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        // Bottom
        seriesPosterAndActionStackView.snp.makeConstraints { (make) in
            make.leading.equalToSuperview().inset(20)
            make.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(-80)
            make.width.equalTo(100)
        }
        
        posterImage.snp.makeConstraints { (make) in
            make.height.equalTo(150)
        }
        
        seriesDesStackView.snp.makeConstraints { (make) in
            make.top.trailing.bottom.equalToSuperview().inset(8)
            make.leading.equalTo(seriesPosterAndActionStackView.snp.trailing).offset(12)
        }
        
        
    }
    
    func configure(viewModel: SeriesDetailsHeaderViewModel) {
        presenter = viewModel.presenter
        series = viewModel.series
        cover = viewModel.cover
        setViewData()
    }
    
    func setViewData(){
        
        coverImage.kf.setImage(with: URL(string: cover ?? series?.poster ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
        posterImage.kf.setImage(with: URL(string: series?.poster ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
        seriesTitle.text = series?.title ?? "N/A"
        seriesGenre.text = propertyFormat(genre: series?.genres)
        seriesDate.text = series?.year?.description ?? "N/A"
        seriesRated.text = series?.rated ?? "N/A"
        seriesImdb.text = series?.imdbRating ?? "N/A"
        seriesViews.text = series?.views?.formatViewsNumber()
        seriesDes.text = series?.plot ?? "N/A"
        
    }
    
    @objc func trailerAction(_ sender:UIButton){
        presenter?.trailerButtonDidClicked()
    }
    
    
}

extension SeriesDetailsHeaderTableViewCell  {
    func propertyFormat(genre: [Property]?) -> String{
        var genreTitleArr = [String]()
        
        if let items = genre {
            for item in items {
                genreTitleArr.append(item.name ?? "")
            }
        }
        
        let one = genreTitleArr.description.replacingOccurrences(of: "[", with: "")
        let two = one.replacingOccurrences(of: "]", with: "")
        let three = two.replacingOccurrences(of: "\"", with: "")
        
        return three
    }
}
