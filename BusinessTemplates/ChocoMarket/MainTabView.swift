//
//  MainTabView.swift
//  ChocoMarket — BusinessTemplates
//
//  Root TabView for the niche marketplace template.
//  Tab accent color driven by AppConfiguration.accentColor (gold #C9A84C).
//

import SwiftUI

struct ChocoMainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            ChocoCatalogView()
                .tabItem {
                    Label("Каталог", systemImage: "square.grid.2x2.fill")
                }
                .tag(0)

            ChocoCartView()
                .tabItem {
                    Label("Корзина", systemImage: "bag.fill")
                }
                .tag(1)

            ChocoProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.fill")
                }
                .tag(2)
        }
        .accentColor(Color(hex: "#C9A84C") ?? .yellow)
    }
}

#Preview {
    ChocoMainTabView()
}
