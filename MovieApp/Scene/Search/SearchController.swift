//
//  SearchController.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 21.10.25.
//

import UIKit

class SearchController: BaseController {
    
    private let viewModel = SearchViewModel()
    private var searchTimer: Timer?
    
    private lazy var searchController: UISearchController = {
        let sc = UISearchController(searchResultsController: nil)
        sc.searchResultsUpdater = self
        sc.obscuresBackgroundDuringPresentation = false
        sc.searchBar.placeholder = "Search movies..."
        sc.searchBar.delegate = self
        return sc
    }()
    
    private lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.backgroundColor = .systemBackground
        tv.delegate = self
        tv.dataSource = self
        tv.register(SearchMovieCell.self, forCellReuseIdentifier: SearchMovieCell.identifier)
        tv.rowHeight = 120
        tv.keyboardDismissMode = .onDrag
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()
    
    private lazy var emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "Search for movies"
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        title = "Search"
        view.backgroundColor = .systemBackground
        
        // Setup search controller
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
        
        // Add subviews
        view.addSubview(tableView)
        view.addSubview(emptyStateLabel)
        view.addSubview(activityIndicator)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        updateEmptyState()
    }
    
    override func configureViewModel() {
        viewModel.success = { [weak self] in
            self?.activityIndicator.stopAnimating()
            self?.tableView.reloadData()
            self?.updateEmptyState()
        }
        
        viewModel.error = { [weak self] errorMessage in
            self?.activityIndicator.stopAnimating()
            print("Search error: \(errorMessage)")
        }
    }
    
    private func updateEmptyState() {
        let hasResults = !viewModel.searchResults.isEmpty
        let isSearching = !(searchController.searchBar.text?.isEmpty ?? true)
        
        if isSearching && !hasResults && !activityIndicator.isAnimating {
            emptyStateLabel.text = "No results found"
            emptyStateLabel.isHidden = false
        } else if !isSearching {
            emptyStateLabel.text = "Search for movies"
            emptyStateLabel.isHidden = false
        } else {
            emptyStateLabel.isHidden = true
        }
        
        tableView.isHidden = !hasResults
    }
    
    private func performSearch(query: String) {
        guard !query.isEmpty else {
            viewModel.clearResults()
            tableView.reloadData()
            updateEmptyState()
            return
        }
        
        activityIndicator.startAnimating()
        viewModel.searchMovies(query: query)
    }
    
    private func navigateToMovieDetail(movieId: Int) {
        let detailVC = MovieDetailController(movieId: movieId)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
extension SearchController: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        guard let query = searchController.searchBar.text else { return }
        
        searchTimer?.invalidate()
        searchTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { [weak self] _ in
            self?.performSearch(query: query)
        }
    }
}
extension SearchController: UISearchBarDelegate {
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        viewModel.clearResults()
        tableView.reloadData()
        updateEmptyState()
    }
}

extension SearchController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.searchResults.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SearchMovieCell.identifier, for: indexPath) as! SearchMovieCell
        cell.configure(with: viewModel.searchResults[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        guard let movieId = viewModel.searchResults[indexPath.row].id else { return }
        navigateToMovieDetail(movieId: movieId)
    }
}

