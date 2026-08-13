//
//  HomeViewModel.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import Foundation

struct HomeModel {
    let title: String
    let movies: [MovieResult]
}

final class HomeViewModel {
    let manager = HomeManager()
    
    var items = [HomeModel]()
    
    var success: (() -> Void)?
    var error: ((String) -> Void)?
    
    func getMovieData() {
        items.removeAll()
        getPopularMovies()
        getUpcomingMovies()
        getTopRatedMovies()
        getNowPlayingMovies()
    }
    
    func getPopularMovies() {
        manager.getPopularMovies { data, errorMessage in
            if let errorMessage {
                self.error?(errorMessage)
            } else if let data {
                self.items.append(.init(title: "Popular", movies: data.results ?? []))
                self.success?()
            }
        }
    }
    
    func getNowPlayingMovies() {
        manager.getNowPlayingMovies { data, errorMessage in
            if let errorMessage {
                self.error?(errorMessage)
            } else if let data {
                self.items.append(.init(title: "Now Playing", movies: data.results ?? []))
                self.success?()
            }
        }
    }
    
    func getTopRatedMovies() {
        manager.getTopRatedMovies { data, errorMessage in
            if let errorMessage {
                self.error?(errorMessage)
            } else if let data {
                self.items.append(.init(title: "Top Rated", movies: data.results ?? []))
                self.success?()
            }
        }
    }
    
    func getUpcomingMovies() {
        manager.getUpcomingMovies { data, errorMessage in
            if let errorMessage {
                self.error?(errorMessage)
            } else if let data {
                self.items.append(.init(title: "Upcoming", movies: data.results ?? []))
                self.success?()
            }
        }
    }
    
    func reset() {
        items.removeAll()
    }
}
