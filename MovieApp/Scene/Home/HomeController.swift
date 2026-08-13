//
//  HomeController.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import UIKit

class HomeController: BaseController {
    private let viewModel = HomeViewModel()
    private let refreshController = UIRefreshControl()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemBackground
        cv.dataSource = self
        cv.delegate = self
        cv.register(HomeCell.self, forCellWithReuseIdentifier: HomeCell.identifier)
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    override func configureUI() {
        refreshController.addTarget(self, action: #selector(pullToRefresh), for: .valueChanged)
        collectionView.refreshControl = refreshController
    }
    
    @objc private func pullToRefresh() {
        viewModel.reset()
        viewModel.getMovieData()
    }
    
    override func configureViewModel() {
        viewModel.getMovieData()
        
        viewModel.success = {
            self.collectionView.reloadData()
            self.refreshController.endRefreshing()
        }
        
        viewModel.error = { errorMessage in
            print("Error: \(errorMessage)")
            self.refreshController.endRefreshing()
        }
    }
    
    private func navigateToMovieDetail(movieId: Int) {
        let detailVC = MovieDetailController(movieId: movieId)
        navigationController?.pushViewController(detailVC, animated: true)
     }
}
extension HomeController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HomeCell.identifier, for: indexPath) as! HomeCell
        let model = viewModel.items[indexPath.item]
        cell.configure(data: model)
        cell.delegate = self
        cell.indexPath = indexPath
        cell.movieTapHandler = { [weak self] movieId in
            self?.navigateToMovieDetail(movieId: movieId)
        }
        return cell
    }
}
extension HomeController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: 312)
    }
}

extension HomeController: HomeCellDelegate {
    func didTapSeeAll(at indexPath: IndexPath) {
        let categoryData = viewModel.items[indexPath.item]
        
        let movieListVC = AllMoviesController(
            categoryTitle: categoryData.title,
            movies: categoryData.movies,
            categoryType: MovieCategory.fromTitle(categoryData.title)
        )
        
        navigationController?.pushViewController(movieListVC, animated: true)
    }
}
