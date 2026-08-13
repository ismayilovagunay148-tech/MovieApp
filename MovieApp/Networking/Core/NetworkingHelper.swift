//
//  NetworkingHelper.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import Foundation
import Alamofire

enum Endpoint: String {
    case popularMovies = "movie/popular"
    case nowPlaying = "movie/now_playing"
    case topRated = "movie/top_rated"
    case upcoming = "movie/upcoming"
    case popularActors = "person/popular"
}

final class NetworkingHelper {
    private let version = "3"
    private let baseURL = "https://api.themoviedb.org/"
    private let imageBaseURL = "https://image.tmdb.org/t/p/original"
    
    let headers: HTTPHeaders = ["Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlMjI1MzQxNmZhYzBjZDI0NzYyOTFlYjMzYzkyYmViNyIsIm5iZiI6MTY0ODYyMDAzNC4xNTgwMDAyLCJzdWIiOiI2MjQzZjIwMmM1MGFkMjAwNWNkZTk1ZjAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.xs9Bib0qWPDMeB9YXyPkYa4CzmQ5W4-N6rgdaLRPlZc"]
    
    static let shared = NetworkingHelper()
    
    private init() {}
    
    func configureURL(endpoint: Endpoint) -> String {
        baseURL + version + "/" + endpoint.rawValue
    }
    
    func configureURL(endpoint: String) -> String {
        baseURL + version + "/" + endpoint
    }
    
    func configureImageURL(path: String) -> String {
        imageBaseURL + path
    }
}
