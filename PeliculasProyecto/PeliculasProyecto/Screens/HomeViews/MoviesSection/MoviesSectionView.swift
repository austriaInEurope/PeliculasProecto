//
//  SwiftUIView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 29.10.2025.
//

import SwiftUI


// Секция фильмов
struct MoviesSectionView: View {
    let title: String
    let movies: [Movie]
    let isHorizontal: Bool = true
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                
                if isHorizontal {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(movies) { movie in
                                MovieCard(movie: movie)
                            }
                        }
                        .padding(.horizontal)
                    }
                } else {
                    LazyVGrid(columns: [
                        GridItem(.flexible()), //изменение размера столбиков или строк (фильмы выстроены в сетке)
                        GridItem(.flexible()) // 2*2 размером сетка
                    ], spacing: 15) {
                        ForEach(movies.prefix(6)) { movie in
                            NavigationLink(destination: MovieDetailView(movie: movie)) {
                                MovieGridItem(movie: movie)
                                //ye;yj gthtltkfnm yfdbufwb.
                            }
                            
                        }
                        
                    }
                    .padding(.horizontal)
                }
            }
        }
        
    }
    ///
}

#Preview {
    var movie = Movie(id: 1, title: "Test", overview: "Группа людей, которые никак друг с другом не связаны, неизвестным образом внезапно оказываются в странной кубической комнате, каждая грань которой снабжена люком, ведущим в другую такую же комнату. Единственная разница между комнатами — это их цвет и наличие разнообразных смертоносных ловушек. Совместными усилиями эти пятеро пытаются найти ключ к выходу из этого гигантского сооружения.", posterPath: "01.01.2000", voteAverage: 10, releaseDate: "24.12.2000")
    var movie2 = Movie(id: 1, title: "Test", overview: "Группа людей, которые никак друг с другом не связаны, неизвестным образом внезапно оказываются в странной кубической комнате, каждая грань которой снабжена люком, ведущим в другую такую же комнату. Единственная разница между комнатами — это их цвет и наличие разнообразных смертоносных ловушек. Совместными усилиями эти пятеро пытаются найти ключ к выходу из этого гигантского сооружения.", posterPath: "01.01.2000", voteAverage: 10, releaseDate: "24.12.2000")
    var movie3 = Movie(id: 1, title: "Test", overview: "Группа людей, которые никак друг с другом не связаны, неизвестным образом внезапно оказываются в странной кубической комнате, каждая грань которой снабжена люком, ведущим в другую такую же комнату. Единственная разница между комнатами — это их цвет и наличие разнообразных смертоносных ловушек. Совместными усилиями эти пятеро пытаются найти ключ к выходу из этого гигантского сооружения.", posterPath: "01.01.2000", voteAverage: 10, releaseDate: "24.12.2000")
    
    MoviesSectionView(title: "String", movies: [movie, movie2, movie3])
}
