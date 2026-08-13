//
//  MovieCategory.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 17.10.25.
//

import Foundation

enum MovieCategory {
    case popular
    case nowPlaying
    case topRated
    case upcoming
    
    static func fromTitle(_ title: String) -> MovieCategory {
        switch title {
        case "Popular":
            return .popular
        case "Now Playing":
            return .nowPlaying
        case "Top Rated":
            return .topRated
        case "Upcoming":
            return .upcoming
        default:
            return .popular
        }
    }
}
