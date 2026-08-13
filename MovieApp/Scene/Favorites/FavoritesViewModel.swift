//
//  FavoritesViewModel.swift
//  MovieApp
//
//  Created by Gunay Ismayilova on 02.11.25.
//

import Foundation
import FirebaseFirestore

final class FavoritesViewModel {
    
    private let manager = FavoritesManager.shared
    var favorites = [FavoriteMovie]()
    private var listener: ListenerRegistration?
    
    var success: (() -> Void)?
    var error: ((String) -> Void)?
    
    func fetchFavorites() {
        manager.getAllFavorites { [weak self] favorites, errorMessage in
            if let errorMessage = errorMessage {
                self?.error?(errorMessage)
            } else if let favorites = favorites {
                self?.favorites = favorites
                self?.success?()
            }
        }
    }
    
    func startObserving() {
        listener = manager.observeFavorites { [weak self] favorites in
            self?.favorites = favorites
            self?.success?()
        }
    }
    
    func stopObserving() {
        listener?.remove()
        listener = nil
    }
    
    func addFavorite(movie: FavoriteMovie, completion: @escaping (Bool) -> Void) {
        manager.addFavorite(movie: movie) { success, errorMessage in
            if let errorMessage = errorMessage {
                print(errorMessage)
            }
            completion(success)
        }
    }
    
    func removeFavorite(movieId: Int, completion: @escaping (Bool) -> Void) {
        manager.removeFavorite(movieId: movieId) { success, errorMessage in
            if let errorMessage = errorMessage {
                print(errorMessage)
            }
            completion(success)
        }
    }
    
    func isFavorite(movieId: Int, completion: @escaping (Bool) -> Void) {
        manager.isFavorite(movieId: movieId, completion: completion)
    }
    
    func toggleFavorite(movie: FavoriteMovie, completion: @escaping (Bool) -> Void) {
        manager.isFavorite(movieId: movie.id) { [weak self] isFavorite in
            if isFavorite {
                self?.removeFavorite(movieId: movie.id, completion: completion)
            } else {
                self?.addFavorite(movie: movie, completion: completion)
            }
        }
    }
}
