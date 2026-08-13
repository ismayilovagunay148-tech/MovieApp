//
//  SearchManager.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 21.10.25.
//

import Foundation

class SearchManager {
    
    private let manager = NetworkManager()
    
    func searchMovies(query: String, completion: @escaping ((Movie?, String?) -> Void)) {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        
        let url = NetworkingHelper.shared.configureURL(endpoint: "search/movie?query=\(encodedQuery)")
        
        manager.request(url: url,
                        model: Movie.self,
                        completion: completion)
    }
}
