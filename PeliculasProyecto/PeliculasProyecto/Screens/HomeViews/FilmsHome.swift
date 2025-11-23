import SwiftUI
import Combine

// https://api.themoviedb.org/3/movie/popular

//для основногот экрана
//что приходит
//"adult": false,
//            "backdrop_path": "/iwgl8zlrrfvfWp9k9Paj8lvFEvS.jpg",
//            "id": 807,
//            "title": "Se7en",
//            "original_title": "Se7en",
//            "overview": "Two homicide detectives are on a desperate hunt for a serial killer whose crimes are based on the \"seven deadly sins\" in this dark and haunting film that takes viewers from the tortured remains of one victim to the next. The seasoned Det. Somerset researches each sin in an effort to get inside the killer's mind, while his novice partner, Mills, scoffs at his efforts to unravel the case.",
//            "poster_path": "/191nKfP0ehp3uIvWqgPbFmI4lv9.jpg",
//            "media_type": "movie",
//            "original_language": "en",
//            "genre_ids": [
//                80,
//                9648,
//                53
//            ],
//            "popularity": 13.2001,
//            "release_date": "1995-09-22",
//            "video": false,
//            "vote_average": 8.377,
//            "vote_count": 22288


// Главный экран
struct HomeView: View {
    @StateObject private var homeVM = HomeViewModel()
    var networkService = NetworkService()
    //@ObservedObject var modelMovie = Movie()
    let categories = ["Popular", "Now Playing", "Upcoming", "Top Rated"]
    
   
   //присылает инфу к карточкам фильмов исход яиз того что тприходит с сервера
    private var popularMovies: [Movie] {
        ///movie структура для подсказки что как пока не убираю
//        struct Movie: Codable, Identifiable {
//            let id: Int
//            let title: String
//            let overview: String
//            let posterPath: String?
//            let voteAverage: Double
//            let releaseDate: String?
//            
//            var fullPosterURL: URL? { //проход к сайту moviedb
//                guard let posterPath = posterPath else { return nil }
//                return URL(string: "https://image.tmdb.org/t/p/w500\(posterPath)")
//            }
        return $homeVM.recommended.wrappedValue
    }
    

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {

                    // Поиск
                    SearchBar(text: $homeVM.searchText)

                    // Категории
                    CategoriesView(selectedCategory: $homeVM.selectedCategory, categories: categories)

                    // Популярные фильмы
                    //отображение фильмов в карусели 
                    MoviesSectionView(title: "Popular Movies", movies: homeVM.recommended)
                    //MARK: так расписать
//                    title: "Popular Movies",
//                                            movies: homeVM.recommended,
//                                            isHorizontal: true,
//                                            onMovieTap: { movie in
//                                                selectedMovie = movie
                    //MARK: navigationTitle чере эту штуку выводить описание(отдельная структура)
                }
                .padding(.vertical)
            }
            .navigationTitle("Movies")
            .background(Color(.systemGroupedBackground))
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    homeVM.loadRecommendations(for: 550)
                    
                    //print("loadRecommendations: ", homeVM.loadRecommendations(for: 550))// то что приходит со странцы - тут отображение строк с фильмами
                    //print("featuredMovie: ", homeVM.featuredMovie?.title) //
                    //print("homeVM.recommended: ", homeVM.recommended)
                }
                    
                
            }
        }
    }
}

// Предпросмотр
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        TabbedMainView()
    }
}
