//
//  SearchViewModel.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 21.10.25.
//

import Foundation

final class SearchViewModel {
    
    private let manager = SearchManager()
    
    var searchResults = [MovieResult]()
    
    var success: (() -> Void)?
    var error: ((String) -> Void)?
 
    func searchMovies(query: String) {
        let trimmedQuery = query.trimmingCharacters(in: .whitespaces)
        
        guard !trimmedQuery.isEmpty else {
            clearResults()
            success?()
            return
        }
        
        manager.searchMovies(query: trimmedQuery) { [weak self] data, errorMessage in
            if let errorMessage = errorMessage {
                self?.error?(errorMessage)
            } else if let data = data {
                self?.searchResults = data.results ?? []
                self?.success?()
            }
        }
    }
    
    func clearResults() {
        searchResults.removeAll()
    }
}
