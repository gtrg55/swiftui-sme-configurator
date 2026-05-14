//
//  CatalogView.swift
//  ChocoMarket — BusinessTemplates
//
//  Tile-grid product catalog with category filter.
//  Visual accent on food photography: square 1:1 cards with overlay labels.
//  Brand palette: dark chocolate (#3E1C00) + gold (#C9A84C).
//

import SwiftUI

// MARK: - Catalog View

struct ChocoCatalogView: View {

    @State private var selectedCategory: ChocoCategory? = nil
    @State private var searchText = ""

    let products: [ChocoProduct] = ChocoMarketData.catalog

    private var filtered: [ChocoProduct] {
        products.filter { product in
            let matchesCategory = selectedCategory == nil || product.category == selectedCategory
            let matchesSearch   = searchText.isEmpty || product.name.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    // 2-column grid
    let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "#1A0A00").ignoresSafeArea()

                VStack(spacing: 0) {
                    headerView
                    searchBar
                    categoryPicker
                    productGrid
                }
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: Header

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("ChocoMarket")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                Text("Премиальный шоколад")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.55))
            }
            Spacer()
            Image(systemName: "bag.fill")
                .font(.system(size: 22))
                .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                .padding(10)
                .background(Color.white.opacity(0.08))
                .clipShape(Circle())
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
    }

    // MARK: Search Bar

    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.45))
            TextField("Найти шоколад…", text: $searchText)
                .foregroundColor(.white)
                .accentColor(Color(hex: "#C9A84C") ?? .yellow)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.07))
        .cornerRadius(12)
        .padding(.horizontal, 20)
        .padding(.bottom, 12)
    }

    // MARK: Category Picker

    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                CategoryChip(label: "Все", isSelected: selectedCategory == nil) {
                    selectedCategory = nil
                }
                ForEach(ChocoCategory.allCases) { cat in
                    CategoryChip(label: cat.rawValue, isSelected: selectedCategory == cat) {
                        selectedCategory = cat
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 14)
    }

    // MARK: Product Grid

    private var productGrid: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(filtered) { product in
                    ChocoProductCard(product: product)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }
}

// MARK: - Category Chip

struct CategoryChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(isSelected ? Color(hex: "#1A0A00") ?? .black : .white.opacity(0.7))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    isSelected
                        ? (Color(hex: "#C9A84C") ?? .yellow)
                        : Color.white.opacity(0.1)
                )
                .cornerRadius(20)
        }
    }
}

// MARK: - Product Card

struct ChocoProductCard: View {
    let product: ChocoProduct
    @State private var addedToCart = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Square image tile
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.06))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 36))
                            .foregroundColor(.white.opacity(0.12))
                    )

                if product.isNew {
                    Text("NEW")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(Color(hex: "#1A0A00") ?? .black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color(hex: "#C9A84C") ?? .yellow)
                        .cornerRadius(6)
                        .padding(8)
                }

                if let cocoa = product.cocoa {
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Text("\(cocoa)%")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.black.opacity(0.5))
                                .cornerRadius(6)
                                .padding(8)
                        }
                    }
                }
            }

            // Info
            Text(product.name)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(2)

            Text(product.subtitle)
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.5))
                .lineLimit(1)

            HStack {
                Text(product.price)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)

                Spacer()

                Button {
                    withAnimation(.spring(response: 0.3)) { addedToCart = true }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        addedToCart = false
                    }
                } label: {
                    Image(systemName: addedToCart ? "checkmark" : "plus")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(addedToCart ? .white : Color(hex: "#1A0A00") ?? .black)
                        .frame(width: 30, height: 30)
                        .background(
                            addedToCart
                                ? Color.green
                                : (Color(hex: "#C9A84C") ?? .yellow)
                        )
                        .clipShape(Circle())
                }
            }
        }
        .padding(12)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
}

// MARK: - Sample Data

enum ChocoMarketData {
    static let catalog: [ChocoProduct] = [
        ChocoProduct(imageName: "choco1", name: "Гренада 72%", subtitle: "Фруктовые ноты, долгое послевкусие", price: "890 ₽", priceValue: 890, category: .bitter, cocoa: 72, weight: "80 г", isNew: true),
        ChocoProduct(imageName: "choco2", name: "Эквадор 85%", subtitle: "Интенсивный тёмный, минимум сахара", price: "1 100 ₽", priceValue: 1100, category: .bitter, cocoa: 85, weight: "80 г", isNew: false),
        ChocoProduct(imageName: "choco3", name: "Альпийское молоко", subtitle: "Нежный, сливочный, классика", price: "650 ₽", priceValue: 650, category: .milk, cocoa: 36, weight: "100 г", isNew: false),
        ChocoProduct(imageName: "choco4", name: "Фундук & карамель", subtitle: "Молочный с хрустящим пралине", price: "750 ₽", priceValue: 750, category: .milk, cocoa: 34, weight: "100 г", isNew: true),
        ChocoProduct(imageName: "choco5", name: "Белый с малиной", subtitle: "Ягодная кислинка, белая база", price: "720 ₽", priceValue: 720, category: .white, cocoa: nil, weight: "80 г", isNew: false),
        ChocoProduct(imageName: "choco6", name: "Набор Дегустатора", subtitle: "6 плиток, 3 вертикали какао", price: "3 490 ₽", priceValue: 3490, category: .giftSets, cocoa: nil, weight: "480 г", isNew: true),
        ChocoProduct(imageName: "choco7", name: "Подарочный Noir", subtitle: "Ассорти горького 70-85%", price: "2 200 ₽", priceValue: 2200, category: .giftSets, cocoa: nil, weight: "320 г", isNew: false),
        ChocoProduct(imageName: "choco8", name: "Перу 70%", subtitle: "Цветочный аромат, лёгкая кислинка", price: "950 ₽", priceValue: 950, category: .bitter, cocoa: 70, weight: "80 г", isNew: false),
    ]
}

#Preview {
    ChocoCatalogView()
}
