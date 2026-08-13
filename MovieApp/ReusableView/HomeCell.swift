//
//  HomeCell.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import UIKit

protocol HomeCellDelegate: AnyObject {
    func didTapSeeAll(at indexPath: IndexPath)
}

class HomeCell: UICollectionViewCell {
    weak var delegate: HomeCellDelegate?
    var indexPath: IndexPath?
    var movieTapHandler: ((Int) -> Void)?
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .black
        label.font = .systemFont(ofSize: 20)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var seeAllButton: UIButton = {
            let button = UIButton(type: .system)
            button.setTitle("See All", for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
            button.addTarget(self, action: #selector(seeAllTapped), for: .touchUpInside)
            button.translatesAutoresizingMaskIntoConstraints = false
            return button
    }()
    
    private lazy var collection: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
//        layout.minimumInteritemSpacing = 16
        layout.scrollDirection = .horizontal
        layout.sectionInset = .init(top: 0, left: 24, bottom: 0, right: 0)
        
        let collectionView = UICollectionView(frame: .zero,
                                              collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(TopImageBottomLabelCell.self,
                                forCellWithReuseIdentifier: "TopImageBottomLabelCell")
        return collectionView
    }()
    
    static let identifier = "HomeCell"
    
    private var items = [MovieResult]()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureConstraints() {
        addSubview(titleLabel)
        addSubview(seeAllButton)
        addSubview(collection)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32),
            
            seeAllButton.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),
            seeAllButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
                        
            collection.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            collection.leadingAnchor.constraint(equalTo: leadingAnchor),
            collection.trailingAnchor.constraint(equalTo: trailingAnchor),
            collection.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    @objc private func seeAllTapped() {
            guard let indexPath = indexPath else { return }
            delegate?.didTapSeeAll(at: indexPath)
    }
    
    func configure(data: HomeModel) {
        titleLabel.text = data.title
        items = data.movies
        collection.reloadData()
    }
    
    func configure(sectionTitle: String, movies: [MovieResult]) {
        titleLabel.text = sectionTitle
        self.items = movies
        collection.reloadData()
    }
}

extension HomeCell: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TopImageBottomLabelCell", for: indexPath) as! TopImageBottomLabelCell
        cell.configure(data: items[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let movieId = items[indexPath.item].id else { return }
        movieTapHandler?(movieId)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        .init(width: 168, height: collectionView.frame.height)
    }
}

