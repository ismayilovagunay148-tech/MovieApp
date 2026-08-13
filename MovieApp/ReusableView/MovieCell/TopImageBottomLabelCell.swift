//
//  TopImageBottomLabelCell.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import UIKit

protocol TopImageBottomLabelCellProtocol {
    var titleText: String { get }
    var imageURL: String { get }
}

class TopImageBottomLabelCell: UICollectionViewCell {
    private let movieImage: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let movieNameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.addSubview(movieImage)
        contentView.addSubview(movieNameLabel)
        
        NSLayoutConstraint.activate([
            movieImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            movieImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            movieImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            movieNameLabel.topAnchor.constraint(equalTo: movieImage.bottomAnchor, constant: 8),
            movieNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            movieNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            movieNameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
    func configure(data: TopImageBottomLabelCellProtocol) {
        movieNameLabel.text = data.titleText
        movieImage.loadImage(path: data.imageURL)
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        movieImage.image = nil
        movieNameLabel.text = nil
    }
}



        
        
