//
//  FavoritesManager.swift
//  MovieApp
//
//  Created by Gunay Ismayilova on 02.11.25.
//

import Foundation
import FirebaseFirestore

class FavoritesManager {
    
    static let shared = FavoritesManager()
    private init() {}
    
    private let db = Firestore.firestore()
    private let deviceId = UIDevice.current.identifierForVendor?.uuidString ?? "unknown_device"
    
    private var favoritesCollection: CollectionReference {
        return db.collection("favorites").document(deviceId).collection("movies")
    }
    
    func addFavorite(movie: FavoriteMovie, completion: @escaping (Bool, String?) -> Void) {
        do {
            let data = try Firestore.Encoder().encode(movie)
            
            favoritesCollection.document("\(movie.id)").setData(data) { error in
                if let error = error {
                    completion(false, error.localizedDescription)
                } else {
                    completion(true, nil)
                }
            }
        } catch {
            completion(false, error.localizedDescription)
        }
    }
    
    func removeFavorite(movieId: Int, completion: @escaping (Bool, String?) -> Void) {
        favoritesCollection.document("\(movieId)").delete { error in
            if let error = error {
                completion(false, error.localizedDescription)
            } else {
                completion(true, nil)
            }
        }
    }
    
    func isFavorite(movieId: Int, completion: @escaping (Bool) -> Void) {
        favoritesCollection.document("\(movieId)").getDocument { snapshot, error in
            if let error = error {
                print(error.localizedDescription)
                completion(false)
            } else {
                completion(snapshot?.exists ?? false)
            }
        }
    }
    
    func getAllFavorites(completion: @escaping ([FavoriteMovie]?, String?) -> Void) {
        favoritesCollection
            .order(by: "added_at", descending: true)
            .getDocuments { snapshot, error in
                if let error = error {
                    completion(nil, error.localizedDescription)
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    completion([], nil)
                    return
                }
                
                let favorites = documents.compactMap { document -> FavoriteMovie? in
                    try? document.data(as: FavoriteMovie.self)
                }
                
                completion(favorites, nil)
            }
    }
    
    func observeFavorites(completion: @escaping ([FavoriteMovie]) -> Void) -> ListenerRegistration {
        return favoritesCollection
            .order(by: "added_at", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print(error.localizedDescription)
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    completion([])
                    return
                }
                
                let favorites = documents.compactMap { document -> FavoriteMovie? in
                    try? document.data(as: FavoriteMovie.self)
                }
                
                completion(favorites)
            }
    }
}
