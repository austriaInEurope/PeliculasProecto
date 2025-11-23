//
//  AccountView.swift
//  PeliculasProyecto
//
//  Created by Кристина Игоревна on 11.10.2025.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("User Profile")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding(.top)
                
                Text("Manage your account and settings")
                    .foregroundColor(.gray)
                    .font(.body)
                
                Spacer()
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
