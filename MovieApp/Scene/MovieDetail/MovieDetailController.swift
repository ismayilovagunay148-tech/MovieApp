//
//  MovieDetailController.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 17.10.25.
//

import UIKit

class MovieDetailController: BaseController {
    
    private let viewModel: MovieDetailViewModel
    private let favoritesViewModel = FavoritesViewModel()
    private var isFavorite = false
    private let movieId: Int
    private let initialIsFavorite: Bool?
    
    private lazy var scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()
    
    private lazy var contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 12
        iv.backgroundColor = .systemGray5
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private lazy var favoriteButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(systemName: "bookmark"), for: .normal)
        button.setImage(UIImage(systemName: "bookmark.fill"), for: .selected)
        button.tintColor = .black
        button.backgroundColor = .systemBackground
        button.layer.cornerRadius = 20
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.2
        button.addTarget(self, action: #selector(favoriteButtonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
            
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var releaseDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var ratingLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var overviewLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.numberOfLines = 0
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var genresLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var runtimeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var similarMoviesTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Similar movies"
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var similarMoviesCollection: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.sectionInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 20)
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.delegate = self
        cv.dataSource = self
        cv.register(TopImageBottomLabelCell.self, forCellWithReuseIdentifier: "TopImageBottomLabelCell")
        cv.translatesAutoresizingMaskIntoConstraints = false
        return cv
    }()
    
    init(movieId: Int, initialIsFavorite: Bool? = nil) {
        self.movieId = movieId
        self.initialIsFavorite = initialIsFavorite
        self.viewModel = MovieDetailViewModel(movieId: movieId)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupNavigationBar()
        checkFavoriteStatus()
    }
    
    private func setupNavigationBar() {
        let favoriteBarButton = UIBarButtonItem(customView: favoriteButton)
        navigationItem.rightBarButtonItem = favoriteBarButton
        
        NSLayoutConstraint.activate([
            favoriteButton.widthAnchor.constraint(equalToConstant: 40),
            favoriteButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }

            
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(posterImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(releaseDateLabel)
        contentView.addSubview(ratingLabel)
        contentView.addSubview(genresLabel)
        contentView.addSubview(runtimeLabel)
        contentView.addSubview(overviewLabel)
        contentView.addSubview(similarMoviesTitleLabel)
        contentView.addSubview(similarMoviesCollection)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            posterImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            posterImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            posterImageView.widthAnchor.constraint(equalToConstant: 200),
            posterImageView.heightAnchor.constraint(equalToConstant: 300),
            
            titleLabel.topAnchor.constraint(equalTo: posterImageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            releaseDateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            releaseDateLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            ratingLabel.topAnchor.constraint(equalTo: releaseDateLabel.bottomAnchor, constant: 12),
            ratingLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            genresLabel.topAnchor.constraint(equalTo: ratingLabel.bottomAnchor, constant: 12),
            genresLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            genresLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            runtimeLabel.topAnchor.constraint(equalTo: genresLabel.bottomAnchor, constant: 8),
            runtimeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            runtimeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            overviewLabel.topAnchor.constraint(equalTo: runtimeLabel.bottomAnchor, constant: 20),
            overviewLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            overviewLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            similarMoviesTitleLabel.topAnchor.constraint(equalTo: overviewLabel.bottomAnchor, constant: 24),
            similarMoviesTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            similarMoviesCollection.topAnchor.constraint(equalTo: similarMoviesTitleLabel.bottomAnchor, constant: 12),
            similarMoviesCollection.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            similarMoviesCollection.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            similarMoviesCollection.heightAnchor.constraint(equalToConstant: 220),
            similarMoviesCollection.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    override func configureViewModel() {
        viewModel.success = { [weak self] in
            self?.updateUI()
        }
        
        viewModel.error = { errorMessage in
            print(errorMessage)
        }
        
        viewModel.getMovieDetail()
        viewModel.getSimilarMovies()
    }
    
    private func updateUI() {
        guard let movie = viewModel.movieDetail else { return }
        
        titleLabel.text = movie.title
        releaseDateLabel.text = movie.releaseDate
        overviewLabel.text = movie.overview
        
        if let rating = movie.voteAverage {
            ratingLabel.text = String(format: "★ %.3f", rating)
        }
        
        if let genres = movie.genres, !genres.isEmpty {
            let genreNames = genres.compactMap { $0.name }.joined(separator: ", ")
            genresLabel.text = "Genres: \(genreNames)"
        }
        
        if let runtime = movie.runtime {
            let hours = runtime / 60
            let minutes = runtime % 60
            runtimeLabel.text = "Runtime: \(hours)h \(minutes)m"
        }
        
        if let posterPath = movie.posterPath {
            let imageURL = NetworkingHelper.shared.configureImageURL(path: posterPath)
            posterImageView.loadImage(from: imageURL)
        }
        
        similarMoviesCollection.reloadData()
    }
    
    private func checkFavoriteStatus() {
        if let initialIsFavorite {
            isFavorite = initialIsFavorite
            favoriteButton.isSelected = initialIsFavorite
            return
        }
        
        favoritesViewModel.isFavorite(movieId: movieId) { [weak self] isFavorite in
            self?.isFavorite = isFavorite
            self?.favoriteButton.isSelected = isFavorite
        }
    }
    
    @objc private func favoriteButtonTapped() {
        guard let movie = viewModel.movieDetail else { return }
        
        let favoriteMovie = FavoriteMovie(from: movie)
        
        isFavorite.toggle()
        favoriteButton.isSelected = isFavorite
        
        UIView.animate(withDuration: 0.1, animations: {
            self.favoriteButton.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.favoriteButton.transform = .identity
            }
        }
        
        favoritesViewModel.toggleFavorite(movie: favoriteMovie) { [weak self] success in
            if !success {
                self?.isFavorite.toggle()
                self?.favoriteButton.isSelected = self?.isFavorite ?? false
            }
        }
    }
            
    private func navigateToMovieDetail(movieId: Int) {
        let detailVC = MovieDetailController(movieId: movieId)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
extension MovieDetailController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.similarMovies.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TopImageBottomLabelCell", for: indexPath) as! TopImageBottomLabelCell
        cell.configure(data: viewModel.similarMovies[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let movieId = viewModel.similarMovies[indexPath.item].id else { return }
        navigateToMovieDetail(movieId: movieId)
    }
    
}
extension MovieDetailController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 120, height: 200)
    }
}
extension UIImageView {
    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let data = data, error == nil else { return }
            
            DispatchQueue.main.async {
                self?.image = UIImage(data: data)
            }
        }.resume()
    }
}
