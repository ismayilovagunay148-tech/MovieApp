//
//  MovieListViewModel.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 12.10.25.
//

import Foundation

final class MovieListViewModel {
    var id: Int
    
    private let manager = ActorManager()
    
    init(id: Int) {
        self.id = id
    }
    
    func getActorMovieList() {
        manager.getActorMovies(actorId: id) { data, error in
            if let error {
                print(error)
            } else if let data {
                print(data)
            }
        }
    }
}
