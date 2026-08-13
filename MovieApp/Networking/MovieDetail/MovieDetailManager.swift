//
//  MovieDetailManager.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 21.10.25.
//

import Foundation

class MovieDetailManager {
    private let manager = NetworkManager()
    
    func getMovieDetail(movieId: Int, completion: @escaping ((MovieDetail?, String?) -> Void)) {
        let url = NetworkingHelper.shared.configureURL(endpoint: "movie/\(movieId)")
        manager.request(url: url,
                        model: MovieDetail.self,
                        completion: completion)
    }
    
    func getSimilarMovies(movieId: Int, completion: @escaping ((Movie?, String?) -> Void)) {
        let url = NetworkingHelper.shared.configureURL(endpoint: "movie/\(movieId)/recommendations")
        manager.request(url: url,
                        model: Movie.self,
                        completion: completion)
    }
}
