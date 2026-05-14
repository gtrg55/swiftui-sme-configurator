//
//  CartView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct CartView: View {
    // Временные данные корзины (в реальном приложении это будет в ViewModel)
    @State private var cartItems: [CartItem] = [
        CartItem(product: Product(imageName: "item1", name: "Набор для ванны", price: "5 990 ₽", category: "Декор", description: "Изысканный набор для фантастического вечера.", priceValue: 5990), quantity: 1),
        CartItem(product: Product(imageName: "item3", name: "Премиум подушка", price: "3 200 ₽", category: "Текстиль", description: "Декоративная подушка из натурального хлопка.", priceValue: 3200), quantity: 2)
    ]
    
    var totalPrice: Double {
        cartItems.reduce(0) { $0 + ($1.product.priceValue * Double($1.quantity)) }
    }
    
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
                
                if cartItems.isEmpty {
                    // Пустая корзина
                    VStack(spacing: 20) {
                        Image(systemName: "bag")
                            .font(.system(size: 80))
                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.5))
                        
                        Text("Корзина пуста")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                        
                        Text("Добавьте товары из каталога")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
                    }
                } else {
                    // Корзина с товарами
                    ZStack {
                        // Основной контент
                        VStack(spacing: 0) {
                            // Заголовок
                            HStack {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Корзина")
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                    
                                    Text("\(cartItems.count) товар(ов)")
                                        .font(.system(size: 15, weight: .medium))
                                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
                                }
                                
                                Spacer()
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 16)
                            .padding(.bottom, 20)
                            
                            // Список товаров
                            ScrollView(showsIndicators: false) {
                                VStack(spacing: 12) {
                                    ForEach($cartItems) { $item in
                                        CartItemRow(
                                            item: $item,
                                            onRemove: {
                                                withAnimation {
                                                    if let index = cartItems.firstIndex(where: { $0.id == item.id }) {
                                                        cartItems.remove(at: index)
                                                    }
                                                }
                                            }
                                        )
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.bottom, 170) // Отступ для итоговой панели
                            }
                            
                            Spacer()
                        }
                        
                        // Итоговая панель внизу (прикреплена)
                        VStack {
                            Spacer()
                            
                            VStack(spacing: 0) {
                                Divider()
                                    .background(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2))
                                
                                VStack(spacing: 16) {
                                    // Итого
                                    HStack {
                                        Text("Итого")
                                            .font(.system(size: 18, weight: .semibold))
                                            .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                        
                                        Spacer()
                                        
                                        Text("\(Int(totalPrice)) ₽")
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                                    }
                                    
                                    // Кнопка оформления заказа
                                    Button(action: {
                                        print("Оформление заказа")
                                    }) {
                                        HStack(spacing: 12) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .font(.system(size: 20, weight: .semibold))
                                            
                                            Text("Оформить заказ")
                                                .font(.system(size: 17, weight: .semibold))
                                        }
                                        .foregroundColor(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 18)
                                        .background(
                                            LinearGradient(
                                                gradient: Gradient(colors: [
                                                    Color(red: 0.85, green: 0.6, blue: 0.7),
                                                    Color(red: 0.75, green: 0.5, blue: 0.6)
                                                ]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(16)
                                        .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.4), radius: 12, x: 0, y: 6)
                                    }
                                }
                                .padding(20)
                                .background(Color.white)
                            }
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Модель товара в корзине
struct CartItem: Identifiable {
    let id = UUID()
    let product: Product
    var quantity: Int
}

// MARK: - Строка товара в корзине
struct CartItemRow: View {
    @Binding var item: CartItem
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Изображение товара
            Image(item.product.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 80)
                .clipped()
                .cornerRadius(12)
            
            // Информация о товаре
            VStack(alignment: .leading, spacing: 6) {
                Text(item.product.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                    .lineLimit(2)
                
                Text(item.product.category)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                
                Text("\(Int(item.product.priceValue)) ₽")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
            }
            
            Spacer()
            
            // Счетчик количества
            VStack(spacing: 8) {
                // Кнопка удаления
                Button(action: onRemove) {
                    Image(systemName: "trash.fill")
                        .font(.system(size: 14))
                        .foregroundColor(Color.red.opacity(0.7))
                }
                
                Spacer()
                
                HStack(spacing: 8) {
                    // Минус
                    Button(action: {
                        if item.quantity > 1 {
                            item.quantity -= 1
                        }
                    }) {
                        Image(systemName: "minus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                    }
                    
                    // Количество
                    Text("\(item.quantity)")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                        .frame(minWidth: 20)
                    
                    // Плюс
                    Button(action: {
                        item.quantity += 1
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                    }
                }
            }
            .frame(height: 80)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.8))
                .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2), radius: 8, x: 0, y: 4)
        )
    }
}

#Preview {
    CartView()
}

