//
//  FavoritesView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 29.10.2025.
//

import SwiftUI


struct FavoritesView: View {
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                Image(systemName: "heart")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                
                Text("No favorites yet")
                    .font(.title2)
                    .foregroundColor(.gray)
                    .padding(.top)
                
                Text("Add movies to your favorites list")
                    .foregroundColor(.gray)
                    .font(.body)
                
                Spacer()
            }
            .navigationTitle("Favorites")
        }
    }
}


//#Preview {
//    FavoritesView()
//}
