//
//  CollectionsView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct CollectionsView: View {
    // Зашитые данные - коллекции товаров
    let collections: [Collection] = [
        Collection(
            title: "Новинки недели",
            subtitle: "Свежие поступления",
            products: [
                Product(imageName: "item1", name: "Набор для ванны", price: "5 990 ₽", category: "Ванна", description: "Подарите себе или близким королевский уход. В этом роскошном наборе есть все для идеального вечера: мерцающая соль для ванн, ароматная бомбочка и питательное масло для тела.", priceValue: 5990),
                Product(imageName: "item2", name: "Воск", price: "2 500 ₽", category: "Воск", description: "Набор нарезанного пармюмированного воска.", priceValue: 2500),
                Product(imageName: "item3", name: "Лепестки для купания", price: "2 000 ₽", category: "Ванна", description: "Красивые парфюмированные лепестнки для ванны создают волшебную атмосферу", priceValue: 2000)
            ],
            icon: "tag"
        ),
        Collection(
            title: "Популярное",
            subtitle: "Выбор покупателей",
            products: [
                Product(imageName: "item4", name: "Ароматический диффузор", price: "5 000 ₽", category: "Диффузоы", description: "Минималистичный стул из массива дуба. Эргономичный дизайн и надежная конструкция.", priceValue: 5000),
                Product(imageName: "item5", name: "Свеча", price: "3 000 ₽", category: "Кухня", description: "Свеча с натуральными ароматами лаванды и ванили. Время горения до 40 часов.", priceValue: 3000),
                Product(imageName: "item6", name: "Духи", price: "7 800 ₽", category: "Искусство", description: "Духи с ароматом ванили и роз.", priceValue: 7800)
            ],
            icon: "heart.fill"
        ),
        Collection(
            title: "Для уюта",
            subtitle: "Создайте атмосферу",
            products: [
                Product(imageName: "item7", name: "Набор из двух свечей", price: "4 000 ₽", category: "Декор", description: "Набор свечей с натуральными ароматами лаванды и ванили. Время горения до 40 часов.", priceValue: 4000),
                Product(imageName: "item1", name: "Набор для ванны", price: "5 990 ₽", category: "Ванна", description: "Подарите себе или близким королевский уход. В этом роскошном наборе есть все для идеального вечера: мерцающая соль для ванн, ароматная бомбочка и питательное масло для тела.", priceValue: 5990),
                Product(imageName: "item3", name: "Лепестки для купания", price: "2 000 ₽", category: "Ванна", description: "Красивые парфюмированные лепестнки для ванны создают волшебную атмосферу", priceValue: 2000)
            ],
            icon: "sofa"
        )
    ]
    
    var body: some View {
        NavigationView {
            ZStack {
                // Розово-золотой градиентный фон
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.95, blue: 0.97),
                        Color(red: 0.98, green: 0.89, blue: 0.85),
                        Color(red: 0.95, green: 0.85, blue: 0.78)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        // Заголовок
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("AURA Home")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                
                                Text("Подборки для вас")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
                            }.padding(.horizontal,20)
                            
                            Spacer()
                            
                            VStack {
                                Text("Корзина").font(Font.caption.bold()).foregroundColor(Color(red: 0.75, green: 0.5, blue: 0.6))
                                Button(action: {
                                    print("Корзина")
                                }) {
                                    Image(systemName: "bag.fill")
                                        .font(.system(size: 22))
                                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                        .frame(width: 44, height: 44)
                                        .background(
                                            Circle()
                                                .fill(Color.white.opacity(0.7))
                                                .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.3), radius: 8, x: 0, y: 4)
                                        )
                                }
                            }
                            .padding(.horizontal,20)
                            .padding(.top, 16)
                        }
                        // Коллекции
                        ForEach(collections) { collection in
                            CollectionSectionView(collection: collection)
                        }
                        
                        Spacer(minLength: 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Секция коллекции
struct CollectionSectionView: View {
    let collection: Collection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Заголовок коллекции
            HStack(spacing: 10) {
                Image(systemName: collection.icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(collection.title)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                    
                    Text(collection.subtitle)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.6))
                }
                
                Spacer()
                
                Image(systemName: "arrow.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
            }
            .padding(.horizontal, 20)
            
            // Горизонтальный скролл товаров
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(collection.products) { product in
                        CollectionProductCard(product: product)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Карточка товара в коллекции
struct CollectionProductCard: View {
    let product: Product
    @State private var showingDetail = false
    
    var body: some View {
        Button(action: {
            showingDetail = true
        }) {
            VStack(alignment: .leading, spacing: 10) {
                // Изображение товара
                Image(product.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 160, height: 200)
                    .clipped()
                    .cornerRadius(16)
                
                // Информация
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                        .lineLimit(2)
                    
                    Text(product.price)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                }
                .frame(width: 160, alignment: .leading)
            }
            .frame(width: 160)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.8))
                    .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2), radius: 10, x: 0, y: 5)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .sheet(isPresented: $showingDetail) {
            ProductDetailView(product: product)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    CollectionsView()
}

