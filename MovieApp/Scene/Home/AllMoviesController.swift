//
//  AllMoviesController.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 17.10.25.
//

import UIKit

class AllMoviesController: BaseController {
    private var movies: [MovieResult]
    private let categoryTitle: String
    private let categoryType: MovieCategory
    private let viewModel = HomeViewModel()
    private var currentPage = 1
    private var isLoadingMore = false
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemBackground
        cv.dataSource = self
        cv.delegate = self
        cv.register(TopImageBottomLabelCell.self, forCellWithReuseIdentifier: "TopImageBottomLabelCell")
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    init(categoryTitle: String, movies: [MovieResult], categoryType: MovieCategory) {
        self.categoryTitle = categoryTitle
        self.movies = movies
        self.categoryType = categoryType
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadMoreMovies()
    }
    
    private func setupUI() {
        title = categoryTitle
        view.backgroundColor = .systemBackground
        
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func loadMoreMovies() {
        guard !isLoadingMore else { return }
        isLoadingMore = true
        currentPage += 1
        
        let manager = HomeManager()
        let completion: (Movie?, String?) -> Void = { [weak self] data, error in
            guard let self = self else { return }
            self.isLoadingMore = false
            
            if let error = error {
                print("Error loading more movies: \(error)")
                return
            }
            
            if let newMovies = data?.results {
                self.movies.append(contentsOf: newMovies)
                self.collectionView.reloadData()
            }
        }
        
        switch categoryType {
        case .popular:
            manager.getPopularMovies(page: currentPage, completion: completion)
        case .nowPlaying:
            manager.getNowPlayingMovies(page: currentPage, completion: completion)
        case .topRated:
            manager.getTopRatedMovies(page: currentPage, completion: completion)
        case .upcoming:
            manager.getUpcomingMovies(page: currentPage, completion: completion)
        }
    }
    
    private func navigateToMovieDetail(movieId: Int) {
        let detailVC = MovieDetailController(movieId: movieId)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
extension AllMoviesController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return movies.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TopImageBottomLabelCell", for: indexPath) as! TopImageBottomLabelCell
        cell.configure(data: movies[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let movieId = movies[indexPath.item].id else { return }
        navigateToMovieDetail(movieId: movieId)
    }
    
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if indexPath.item == movies.count - 5 {
            loadMoreMovies()
        }
    }
}
extension AllMoviesController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 16
        let numberOfItemsPerRow: CGFloat = 2
        let totalPadding = padding * (numberOfItemsPerRow + 1)
        let itemWidth = (collectionView.frame.width - totalPadding) / numberOfItemsPerRow
        let itemHeight = itemWidth * 1.5 + 40
        
        return CGSize(width: itemWidth, height: itemHeight)
    }
}
