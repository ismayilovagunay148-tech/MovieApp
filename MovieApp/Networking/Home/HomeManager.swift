//
//  HomeManager.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 15.10.25.
//

import Foundation

class HomeManager: HomeUseCase {
    private let manager = NetworkManager()
    
    func getPopularMovies(page: Int = 1, completion: @escaping ((Movie?, String?) -> Void)) {
        manager.request(url: HomeEndpoint.popularMovies(page: page).path,
                        model: Movie.self,
                        completion: completion)
    }
    
    func getNowPlayingMovies(page: Int = 1, completion: @escaping ((Movie?, String?) -> Void)) {
        manager.request(url: HomeEndpoint.nowPlaying(page: page).path,
                        model: Movie.self,
                        completion: completion)
    }
    
    func getTopRatedMovies(page: Int = 1, completion: @escaping ((Movie?, String?) -> Void)) {
        manager.request(url: HomeEndpoint.topRated(page: page).path,
                        model: Movie.self,
                        completion: completion)
    }
    
    func getUpcomingMovies(page: Int = 1, completion: @escaping ((Movie?, String?) -> Void)) {
        manager.request(url: HomeEndpoint.upcoming(page: page).path,
                        model: Movie.self,
                        completion: completion)
    }
}
