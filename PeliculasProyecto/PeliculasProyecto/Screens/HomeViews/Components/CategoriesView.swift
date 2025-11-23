//
//  CategoriesView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 24.10.2025.
//

import SwiftUI


// Категории
struct CategoriesView: View {
    @Binding var selectedCategory: String
    let categories: [String]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.self) { category in
                    CategoryButton(
                        title: category,
                        isSelected: selectedCategory == category
                    ) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
