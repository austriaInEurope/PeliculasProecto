//
//  MovieGridItem.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 29.10.2025.
//

import SwiftUI

// Элемент сетки - красота со звездами и тп
struct MovieGridItem: View {
    let movie: Movie
    @ObservedObject var homeViewModel = HomeViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Rectangle()
                .fill(Color.gray.opacity(0.3)) // серый фон филма path
                .frame(height: 120)
                .cornerRadius(8)
                .overlay(
                    VStack {
                        Image(systemName: "film")
                            .font(.title2)
                            .foregroundColor(.gray)
                        

                    }
                )
            
            Text(movie.title)
                .font(.subheadline)
                .fontWeight(.medium)
                .lineLimit(1)
            
            HStack {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption2)
                
                Text(String(format: "%.1f", movie.voteAverage))
                    .font(.caption2)
                
                Spacer()
                
                Text(homeViewModel.movieYear(data: movie.releaseDate))
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
    }
}


//for (int i= 0; i<4; i++) {}
//временно не рабоотает из-щза того что нет конкретного элемента image film
//#Preview {
//    MovieGridItem(movie: Movie1(
//        id: 1,
//        title: "Пример фильма",
//        releaseDate: "2023-10-29",
//        voteAverage: 8.5
//    ))
//}
