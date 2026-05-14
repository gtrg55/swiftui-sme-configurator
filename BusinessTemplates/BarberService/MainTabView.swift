//
//  MainTabView.swift
//  BarberService
//
//  Created on 15.11.2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            BookingView()
                .tabItem {
                    Label("Запись", systemImage: "calendar")
                }
                .tag(0)
            
            ProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.fill")
                }
                .tag(1)
        }
        .accentColor(.black)
    }
}

#Preview {
    MainTabView()
}

