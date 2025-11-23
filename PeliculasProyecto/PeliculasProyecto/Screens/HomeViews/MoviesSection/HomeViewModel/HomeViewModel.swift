//
//  ViewModel.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 09.11.2025.
//

import Foundation
import Combine

// ViewModel for Home
final class HomeViewModel: ObservableObject {
    @Published var featuredMovie: Movie? = nil //избранные фильмы
    @Published var recommended: [Movie] = [] //закинуто первые 5 рекомендованных фильмов в перспективе
    @Published var searchText: String = ""
    @Published var selectedCategory: String = "Popular" //протсото надпись

    private let networkService: NetworkService

    init(networkService: NetworkService = NetworkService.shared) {
        self.networkService = networkService
    }

    func movieYear(data: String?) -> String {
        var count = 0
        var year: String = ""
        if let data = data {
            for char in data {
                count += 1
                year.append(char)
                if count == 4 {
                    return year
                }
            }
        }
        return year
    }
    
    //отсеивает если приходит ответ, что печатаем его, если нет, пишем ошибку
    //именно оно отображается в приложении (App), если работает - ок, нет - ошибка
    func loadRecommendations(for movieId: Int) {
        networkService.fetchMovieRecommendations(movieId: movieId) { [weak self] result in
            
            DispatchQueue.main.async {
                switch result {
                case .success(let movies):
                    self?.recommended = movies
                    self?.featuredMovie = movies.first //начиная с первого избранного
                    print("result success: ", movies)
                case .failure:
                    self?.recommended = []
                    self?.featuredMovie = nil
                }
            }
        }
    }
}
