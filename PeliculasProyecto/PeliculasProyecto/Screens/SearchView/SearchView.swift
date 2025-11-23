//
//  SearchView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 29.10.2025.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            VStack {
                SearchBar(text: $searchText)
                    .padding()
                
                Spacer()
                
                Text("Search for your favorite movies")
                    .foregroundColor(.gray)
                
                Spacer()
            }
            .navigationTitle("Search")
        }
    }
}


#Preview {
    SearchView()
}
