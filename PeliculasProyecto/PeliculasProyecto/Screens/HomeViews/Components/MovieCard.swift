//
//  MovieCard.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 18.11.2025.
//

import SwiftUI
import Combine

// Карточка фильма для горизонтального скролла
struct MovieCard: View {
    let movie: Movie
    @ObservedObject var homeViewModel = HomeViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Заглушка для постера
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 150, height: 200)
                .cornerRadius(12)
                .overlay(
                    VStack {
                        Image(systemName: "film")
                            .font(.title)
                            .foregroundColor(.gray)
                    }
                )
            
            Text(movie.title)
                .font(.headline)
                .lineLimit(1)
                .frame(width: 150)
            
            HStack {
               Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                
                Text(String(format: "%.1f", movie.voteAverage))
                    .font(.caption)
                    .fontWeight(.medium)
                
                Spacer()
                
                Text(homeViewModel.movieYear(data: movie.releaseDate))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
    }
}


//#Preview {
//    MovieCard()
//}
