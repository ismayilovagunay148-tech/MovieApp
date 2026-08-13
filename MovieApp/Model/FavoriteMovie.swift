//
//  FavoriteMovie.swift
//  MovieApp
//
//  Created by Gunay Ismayilova on 02.11.25.
//

import Foundation

struct FavoriteMovie: Codable {
    let id: Int
    let title: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double?
    let overview: String?
    let addedAt: Double 
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case overview
        case addedAt = "added_at"
    }
    
    init(from movieResult: MovieResult) {
        self.id = movieResult.id ?? 0
        self.title = movieResult.title ?? ""
        self.posterPath = movieResult.posterPath
        self.releaseDate = movieResult.releaseDate
        self.voteAverage = movieResult.voteAverage
        self.overview = movieResult.overview
        self.addedAt = Date().timeIntervalSince1970
    }
    
    init(from movieDetail: MovieDetail) {
        self.id = movieDetail.id ?? 0
        self.title = movieDetail.title ?? ""
        self.posterPath = movieDetail.posterPath
        self.releaseDate = movieDetail.releaseDate
        self.voteAverage = movieDetail.voteAverage
        self.overview = movieDetail.overview
        self.addedAt = Date().timeIntervalSince1970
    }
    
    func toMovieResult() -> MovieResult {
        return MovieResult(
            adult: nil,
            backdropPath: nil,
            genreIDS: nil,
            id: id,
            originalLanguage: nil,
            originalTitle: title,
            overview: overview,
            popularity: nil,
            posterPath: posterPath,
            releaseDate: releaseDate,
            title: title,
            video: nil,
            voteAverage: voteAverage,
            voteCount: nil
        )
    }
}
