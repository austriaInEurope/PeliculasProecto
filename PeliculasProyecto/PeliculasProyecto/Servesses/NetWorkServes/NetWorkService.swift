//
//  NetworkService.swift
//  UnSplashTest
//
//  Created by Кристина Игоревна on 24.08.2025.
//

import Foundation
import Combine // новьё без которого оно не раьотает

class NetworkService: ObservableObject {
    

    static let shared = NetworkService()
    private let apiKey = "e9f426080a838de76f648e55be07ae28"
    
    init() {}

    
    //MARK: - Получить рекомендации фильмов
    func fetchMovieRecommendations(movieId: Int, completion: @escaping (Result<[Movie], Error>) -> Void) {
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)/recommendations?api_key=\(apiKey)&language=ru-RU"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(URLError(.badURL)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            do {
                //MARK: print
                print("зашёл")
                let movieResponse = try JSONDecoder().decode(MovieResponse.self, from: data)
                print("movieResponse in NetWorkService: ", movieResponse)
                // Берем первые 5 фильмов
                let firstFiveMovies = Array(movieResponse.results.prefix(5))
                completion(.success(firstFiveMovies))
                
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    //MARK: - Поиск фильма по названию (чтобы получить movie_id)
    func searchMovie(query: String, completion: @escaping (Result<[Movie], Error>) -> Void) {
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
            completion(.failure(URLError(.badURL)))
            return
        }
        
        let urlString = "https://api.themoviedb.org/3/search/movie?api_key=\(apiKey)&query=\(encodedQuery)&language=ru-RU"
        
        guard let url = URL(string: urlString) else {
            completion(.failure(URLError(.badURL)))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            do {
                let movieResponse = try JSONDecoder().decode(MovieResponse.self, from: data)
                completion(.success(movieResponse.results))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}


