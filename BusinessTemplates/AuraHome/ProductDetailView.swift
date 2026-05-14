//
//  ProductDetailView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @Environment(\.dismiss) var dismiss
    @State private var isAddingToCart = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Шапка с кнопкой закрытия
            HStack {
                Spacer()
                
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 28))
                        .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.6))
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 8)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Изображение товара
                    Image(product.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 300)
                        .frame(maxWidth: .infinity)
                        .clipped()
                        .cornerRadius(24)
                        .padding(.horizontal, 20)
                    
                    // Информация о товаре
                    VStack(alignment: .leading, spacing: 16) {
                        // Категория
                        Text(product.category.uppercased())
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                            .tracking(1.2)
                        
                        // Название
                        Text(product.name)
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                        
                        // Цена
                        HStack(spacing: 8) {
                            Text(product.price)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                            
                            Spacer()
                            
                            // Кнопка избранное
                            Button(action: {
                                print("Добавлено в избранное: \(product.name)")
                            }) {
                                Image(systemName: "heart")
                                    .font(.system(size: 24, weight: .medium))
                                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                                    .frame(width: 50, height: 50)
                                    .background(
                                        Circle()
                                            .fill(Color.white)
                                            .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.3), radius: 8, x: 0, y: 4)
                                    )
                            }
                        }
                        .padding(.vertical, 8)
                        
                        // Разделитель
                        Divider()
                            .background(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2))
                            .padding(.vertical, 8)
                        
                        // Описание
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Описание")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                            
                            Text(product.description)
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.8))
                                .lineSpacing(6)
                        }
                        
                        Spacer(minLength: 100)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                }
            }
            
            // Кнопка добавления в корзину (всегда внизу)
            VStack(spacing: 0) {
                Divider()
                    .background(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2))
                
                Button(action: {
                    isAddingToCart = true
                    print("Добавлено в корзину: \(product.name)")
                    
                    // Анимация и автоматическое закрытие
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                        isAddingToCart = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            dismiss()
                        }
                    }
                }) {
                    HStack(spacing: 12) {
                        Image(systemName: isAddingToCart ? "checkmark.circle.fill" : "bag.fill")
                            .font(.system(size: 20, weight: .semibold))
                        
                        Text(isAddingToCart ? "Добавлено!" : "Добавить в корзину")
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
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .disabled(isAddingToCart)
            }
            .background(Color.white)
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 1.0, green: 0.95, blue: 0.97),
                    Color(red: 0.98, green: 0.92, blue: 0.90)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

#Preview {
    ProductDetailView(
        product: Product(
            imageName: "item1",
            name: "Элегантная ваза",
            price: "5 990 ₽",
            category: "Декор",
            description: "Изысканная керамическая ваза ручной работы. Идеально дополнит интерьер в скандинавском стиле.",
            priceValue: 5990
        )
    )
}

