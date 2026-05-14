//
//  MainTabView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            CollectionsView()
                .tabItem {
                    Label("Подборки", systemImage: "sparkles")
                }
                .tag(0)
            
            AllProductsView()
                .tabItem {
                    Label("Все товары", systemImage: "square.grid.2x2")
                }
                .tag(1)
            
            CartView()
                .tabItem {
                    Label("Корзина", systemImage: "bag.fill")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.fill")
                }
                .tag(3)
        }
        .accentColor(Color(red: 0.85, green: 0.6, blue: 0.7)) // Розово-золотой акцент
    }
}

#Preview {
    MainTabView()
}

