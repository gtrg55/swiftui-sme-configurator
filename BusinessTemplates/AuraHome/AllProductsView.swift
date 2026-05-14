//
//  AllProductsView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct AllProductsView: View {
    // Все товары
    let products: [Product] = [
        Product(imageName: "item1", name: "Элегантная ваза", price: "5 990 ₽", category: "Декор", description: "Изысканная керамическая ваза ручной работы. Идеально дополнит интерьер в скандинавском стиле.", priceValue: 5990),
        Product(imageName: "item2", name: "Дизайнерская лампа", price: "8 500 ₽", category: "Освещение", description: "Стильная настольная лампа с регулируемой яркостью. Создает мягкий рассеянный свет.", priceValue: 8500),
        Product(imageName: "item3", name: "Премиум подушка", price: "3 200 ₽", category: "Текстиль", description: "Декоративная подушка из натурального хлопка с гипоаллергенным наполнителем.", priceValue: 3200),
        Product(imageName: "item4", name: "Скандинавский стул", price: "12 900 ₽", category: "Мебель", description: "Минималистичный стул из массива дуба. Эргономичный дизайн и надежная конструкция.", priceValue: 12900),
        Product(imageName: "item5", name: "Керамическая посуда", price: "4 500 ₽", category: "Кухня", description: "Набор тарелок из экологичной керамики. Подходит для использования в микроволновой печи.", priceValue: 4500),
        Product(imageName: "item6", name: "Картина на холсте", price: "7 800 ₽", category: "Искусство", description: "Абстрактная картина маслом на натуральном холсте. Авторская работа молодого художника.", priceValue: 7800),
        Product(imageName: "item7", name: "Ароматические свечи", price: "2 400 ₽", category: "Декор", description: "Набор свечей с натуральными ароматами лаванды и ванили. Время горения до 40 часов.", priceValue: 2400)
    ]
    
    // Сетка с двумя колонками
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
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
                    VStack(spacing: 20) {
                        // Заголовок
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Все товары")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                
                                Text("\(products.count) товаров")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
                            }
                            
                            Spacer()
                            
                            // Фильтр
                            Button(action: {
                                print("Фильтр")
                            }) {
                                Image(systemName: "slider.horizontal.3")
                                    .font(.system(size: 20))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                    .frame(width: 44, height: 44)
                                    .background(
                                        Circle()
                                            .fill(Color.white.opacity(0.7))
                                            .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.3), radius: 8, x: 0, y: 4)
                                    )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        
                        // Сетка товаров
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(products) { product in
                                ProductGridCard(product: product)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Карточка товара в сетке
struct ProductGridCard: View {
    let product: Product
    @State private var isPressed = false
    @State private var showingDetail = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Изображение товара
            ZStack(alignment: .topTrailing) {
                Image(product.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 200)
                    .clipped()
                
                // Кнопка избранное
                Button(action: {
                    print("Избранное: \(product.name)")
                }) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                        .frame(width: 36, height: 36)
                        .background(
                            Circle()
                                .fill(Color.white.opacity(0.9))
                        )
                }
                .padding(10)
            }
            
            // Информация о товаре
            VStack(alignment: .leading, spacing: 8) {
                Text(product.category)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                    .textCase(.uppercase)
                
                Text(product.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                    .lineLimit(2)
                    .frame(height: 40, alignment: .top)
                
                HStack {
                    Text(product.price)
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                    
                    Spacer()
                    
                    // Кнопка в корзину
                    Button(action: {
                        print("В корзину: \(product.name)")
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                    }
                }
            }
            .padding(14)
            .background(Color.white.opacity(0.85))
        }
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.25), radius: 12, x: 0, y: 6)
        .scaleEffect(isPressed ? 0.96 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        .onTapGesture {
            isPressed = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressed = false
                showingDetail = true
            }
        }
        .sheet(isPresented: $showingDetail) {
            ProductDetailView(product: product)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    AllProductsView()
}

