//
//  Models.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 29.10.2025.
//

import Foundation
import Combine // новьё без которого оно не раьотает


// MARK: - Модели данных для TMDB

struct MovieResponse: Codable {
    let results: [Movie]
}

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let voteAverage: Double
    let releaseDate: String?
    
    var fullPosterURL: URL? { //проход к сайту moviedb
        guard let posterPath = posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")
    }
    
    enum CodingKeys: String, CodingKey { //работа с Jason ворматом (то что приходит)
        
        case id, title, overview
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
    }
}
