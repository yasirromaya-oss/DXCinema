//
//  HeaderTableViewCell.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 8/31/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit

class MovieDetailsHeaderTableViewCell: UITableViewCell, MovieDetailsHeaderCellView {
    var presenter: MovieDetailsPresenterProtocol?
    var movie:Movie?
    
    let movieDetailsView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let movieDetailsTopView : UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    let movieDetailsBottomView : UIView = {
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
    
    let movieMainInfoStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    let movieTitle: SimpleMarqueeLabel = {
        let label = SimpleMarqueeLabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.titleFont
        label.shadow()
        label.layer.masksToBounds = true
        return label
    }()
    
    let movieRuntime: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.font = labelTextSizes.subheadFont
        label.shadow()
        return label
    }()
    
    let movieGenre: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        label.numberOfLines = 2
        label.font = labelTextSizes.subheadFont
        label.shadow()
        return label
    }()
    
    let movieExtraInfoStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 4
        return stackView
    }()
    
    let movieDate: UILabel = {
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
    
    
    let movieRated: UILabel = {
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
    
    let movieImdbStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 2
        return stackView
    }()
    
    let movieImdbIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_imdb")
        return imageView
    }()
    
    let movieImdb: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        return label
    }()
    
    let movieViewsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 2
        return stackView
    }()
    
    let movieViewsIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = #imageLiteral(resourceName: "ic_views")
        return imageView
    }()
    
    let movieViews: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.font = labelTextSizes.smallFont
        return label
    }()
    
    let movieDesStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 4
        return stackView
    }()
    
    let movieDesLabel: UILabel = {
        let label = UILabel()
        label.textColor = #colorLiteral(red: 0.5568627451, green: 0.5568627451, blue: 0.5764705882, alpha: 1)
        label.text = "Plot".localized()
        label.font = labelTextSizes.headlineFont
        return label
    }()
    
    let movieDes: UITextView = {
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
    
    let moviePosterAndActionStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 8
        return stackView
    }()
    
    let movieActionButtonsStackView : UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 4
        return stackView
    }()
    
    lazy var playButton : UIButton = {
        let button = UIButton()
        button.setTitleColor( #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        button.setTitle("Play".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.subheadFont
        button.backgroundColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        button.layer.cornerRadius = 4
        button.layer.masksToBounds = true
        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
        button.addTarget(self, action: #selector(MovieDetailsHeaderTableViewCell.playAction(_:)), for: .touchUpInside)
        return button
    }()
    
    lazy var trailerButton : UIButton = {
        let button = UIButton()
        button.setTitleColor( #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        button.setTitle("Trailer".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.subheadFont
        button.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        button.layer.cornerRadius = 4
        button.layer.masksToBounds = true
        if !isIQ {
            button.isHidden = true
        }
        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
        button.addTarget(self, action: #selector(MovieDetailsHeaderTableViewCell.trailerAction(_:)), for: .touchUpInside)
        return button
    }()
    
    lazy var downloadButton : UIButton = {
        let button = UIButton()
        button.setTitleColor( #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) , for: .normal)
        button.setTitle("Download".localized(), for: .normal)
        button.titleLabel?.font = labelTextSizes.subheadFont
        button.backgroundColor = #colorLiteral(red: 0.1098039216, green: 0.1098039216, blue: 0.1176470588, alpha: 1)
        button.layer.cornerRadius = 4
        if !isIQ {
            button.isHidden = true
        }
        button.layer.masksToBounds = true
        button.titleEdgeInsets = UIEdgeInsets(top: 1, left: 4, bottom: 1, right: 4)
        button.addTarget(self, action: #selector(MovieDetailsHeaderTableViewCell.dwonloadAction(_:)), for: .touchUpInside)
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
        
        contentView.addSubview(movieDetailsView)
        
        movieDetailsView.addSubview(movieDetailsTopView)
        movieDetailsView.addSubview(movieDetailsBottomView)
        
        // Top
        movieDetailsTopView.addSubview(coverImage)
        movieDetailsTopView.addSubview(coverImageView)
        movieDetailsTopView.addSubview(movieMainInfoStackView)
        
        // Main
        movieMainInfoStackView.addArrangedSubview(movieTitle)
        movieMainInfoStackView.addArrangedSubview(movieRuntime)
        movieMainInfoStackView.addArrangedSubview(movieGenre)
        movieMainInfoStackView.addArrangedSubview(movieExtraInfoStackView)
        
        // Extra
        movieExtraInfoStackView.addArrangedSubview(movieDate)
        movieExtraInfoStackView.addArrangedSubview(movieRated)
        movieExtraInfoStackView.addArrangedSubview(movieImdbStackView)
        movieExtraInfoStackView.addArrangedSubview(movieViewsStackView)
        
        // Imdb
        movieImdbStackView.addArrangedSubview(movieImdbIcon)
        movieImdbStackView.addArrangedSubview(movieImdb)
        
        // View
        movieViewsStackView.addArrangedSubview(movieViewsIcon)
        movieViewsStackView.addArrangedSubview(movieViews)
        
        // Bottom
        movieDetailsBottomView.addSubview(moviePosterAndActionStackView)
        movieDetailsBottomView.addSubview(movieDesStackView)
        
        // Poster And Actions
        moviePosterAndActionStackView.addArrangedSubview(posterImage)
        moviePosterAndActionStackView.addArrangedSubview(movieActionButtonsStackView)
        
        // Button
        movieActionButtonsStackView.addArrangedSubview(playButton)
        movieActionButtonsStackView.addArrangedSubview(trailerButton)
        movieActionButtonsStackView.addArrangedSubview(downloadButton)
        
        // Des
        movieDesStackView.addArrangedSubview(movieDesLabel)
        movieDesStackView.addArrangedSubview(movieDes)
        
        
        // Snp
        movieDetailsView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        movieDetailsTopView.snp.makeConstraints { (make) in
            make.leading.top.trailing.equalToSuperview()
        }
        
        movieDetailsBottomView.snp.makeConstraints { (make) in
            make.leading.bottom.trailing.equalToSuperview()
            make.top.equalTo(movieDetailsTopView.snp.bottom)
        }
        
        // Top
        coverImageView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        coverImage.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        movieMainInfoStackView.snp.makeConstraints { (make) in
            make.bottom.trailing.equalToSuperview()
            make.leading.equalToSuperview().inset(132)
        }
        
        movieDate.snp.makeConstraints { (make) in
            make.height.equalTo(15)
        }
        
        movieRated.snp.makeConstraints { (make) in
            make.height.equalTo(15)
        }
        
        movieImdbIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        movieViewsIcon.snp.makeConstraints { (make) in
            make.width.height.equalTo(20)
        }
        
        // Bottom
        moviePosterAndActionStackView.snp.makeConstraints { (make) in
            make.leading.equalToSuperview().inset(20)
            make.bottom.equalToSuperview()
            make.top.equalToSuperview().inset(-100)
            make.width.equalTo(100)
        }
        
        posterImage.snp.makeConstraints { (make) in
            make.height.equalTo(150)
        }
        
        movieDesStackView.snp.makeConstraints { (make) in
            make.top.trailing.bottom.equalToSuperview().inset(8)
            make.leading.equalTo(moviePosterAndActionStackView.snp.trailing).offset(12)
        }
        
        
    }
    
    func configure(viewModel: MovieDetailsHeaderViewModel) {
        presenter = viewModel.presenter
        movie = viewModel.movie
        setViewData()
    }
    
    func setViewData(){
        
        coverImage.kf.setImage(with: URL(string: movie?.cover ?? movie?.poster ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
        posterImage.kf.setImage(with: URL(string: movie?.poster ?? movie?.cover ?? "") ,options: [
            .scaleFactor(UIScreen.main.scale),
            .transition(.fade(1)),
            .cacheOriginalImage
        ])
        
        movieTitle.text = movie?.title ?? "N/A"
        movieRuntime.text = (movie?.runtime ?? 0).runtimeFormat()
        movieGenre.text = propertyFormat(genre: movie?.genres)
        movieDate.text = movie?.year?.description ?? "N/A"
        movieRated.text = movie?.rated ?? "N/A"
        movieImdb.text = movie?.imdbRating ?? "N/A"
        movieViews.text = movie?.views?.formatViewsNumber()
        movieDes.text = movie?.plot ?? "N/A"
        
    }
    
    @objc func playAction(_ sender:UIButton){
        presenter?.playButtonDidClicked()
    }
    
    @objc func trailerAction(_ sender:UIButton){
        presenter?.trailerButtonDidClicked()
    }
    
    @objc func dwonloadAction(_ sender:UIButton){
        presenter?.downloadButtonDidClicked()
    }
    
    
}

extension MovieDetailsHeaderTableViewCell  {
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
