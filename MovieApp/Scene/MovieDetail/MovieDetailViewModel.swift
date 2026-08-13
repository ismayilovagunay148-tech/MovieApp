//
//  MovieDetailViewModel.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 17.10.25.
//

import Foundation

final class MovieDetailViewModel {
    private let manager = MovieDetailManager()
    private let movieId: Int
    
    var movieDetail: MovieDetail?
    var similarMovies = [MovieResult]()
    
    var success: (() -> Void)?
    var error: ((String) -> Void)?
    
    init(movieId: Int) {
        self.movieId = movieId
    }
    
    func getMovieDetail() {
        manager.getMovieDetail(movieId: movieId) { [weak self] data, errorMessage in
            if let errorMessage = errorMessage {
                self?.error?(errorMessage)
            } else if let data = data {
                self?.movieDetail = data
                self?.success?()
            }
        }
    }
    
    func getSimilarMovies() {
        manager.getSimilarMovies(movieId: movieId) { [weak self] data, errorMessage in
            if let errorMessage = errorMessage {
                self?.error?(errorMessage)
            } else if let data = data {
                self?.similarMovies = data.results ?? []
                self?.success?()
            }
        }
    }
}
