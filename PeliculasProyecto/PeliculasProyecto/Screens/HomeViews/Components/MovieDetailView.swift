//
//  MovieDetailView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 22.11.2025.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
        @Environment(\.dismiss) private var dismiss
        
        var body: some View {
            NavigationView {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Заголовок
                        Text(movie.title)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        // Постер (если есть URL)
                        if let posterPath = movie.posterPath,
                           let url = URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)") {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .cornerRadius(12)
                            } placeholder: {
                                Rectangle()
                                    .foregroundColor(.gray)
                                    .aspectRatio(2/3, contentMode: .fit)
                            }
                            .frame(maxWidth: 200)
                            .frame(maxWidth: .infinity)
                        }
                        
                        // Рейтинг
                        HStack {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                            Text(String(format: "%.1f", movie.voteAverage))
                                .fontWeight(.semibold)
                           
                        }
                        .padding(.horizontal)
                        
                        // Дата релиза
                        if let releaseDate = movie.releaseDate {
                            Text("Release date: \(releaseDate)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .padding(.horizontal)
                        }
                        
                        // Описание
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Overview")
                                .font(.headline)
                                .fontWeight(.bold)
                            
                            Text(movie.overview)
                                .font(.body)
                                .lineSpacing(4)
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Close") {
                            dismiss()
                        }
                    }
                }
            }
        }
}

#Preview {
    var movie = Movie(id: 1, title: "Test", overview: "Группа людей, которые никак друг с другом не связаны, неизвестным образом внезапно оказываются в странной кубической комнате, каждая грань которой снабжена люком, ведущим в другую такую же комнату. Единственная разница между комнатами — это их цвет и наличие разнообразных смертоносных ловушек. Совместными усилиями эти пятеро пытаются найти ключ к выходу из этого гигантского сооружения.", posterPath: "01.01.2000", voteAverage: 10, releaseDate: "24.12.2000")
    MovieDetailView(movie: movie)
}
