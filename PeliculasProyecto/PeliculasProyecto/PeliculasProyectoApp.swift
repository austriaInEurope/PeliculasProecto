//
//  PeliculasProyectoApp.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 11.10.2025.
//

import SwiftUI

@main
struct PeliculasProyectoApp: App {
    @StateObject var homeVM = HomeViewModel()
    var body: some Scene {
    
        WindowGroup {
            TabbedMainView()
                .onAppear() {
                    DispatchQueue.main.async {
                        homeVM.loadRecommendations(for: 1156594)
                    }
                    

                }
        }
    }
}
