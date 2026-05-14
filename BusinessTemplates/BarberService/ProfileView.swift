//
//  ProfileView.swift
//  BarberService
//
//  Created on 15.11.2025.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            ZStack {
                // Фоновый градиент
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.99, green: 0.99, blue: 0.99),
                        Color(red: 0.2, green: 0.2, blue: 0.2)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Заголовок
                        Text("Ваш профиль")
                            .font(.title)
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, 16)
                        
                        // Бонусная карта
                        Image("bonusCard")
                            .resizable()
                            .aspectRatio(contentMode: .fill) // Это заставит изображение заполнить фрейм, потенциально обрезая края
                            .frame(width: 350, height: 200)
                          
                            .cornerRadius(16)
                            .clipped() // 👈 ДОБАВИТЬ ЭТОТ МОДИФИКАТОР
                            
                        
                        // Кнопка последние записи
                        ProfileButton(
                            title: "Последние записи",
                            icon: "clock.arrow.circlepath",
                            action: {
                                print("Последние записи")
                            }
                        )
                        
                        // Кнопка связаться с поддержкой
                        ProfileButton(
                            title: "Связаться с поддержкой",
                            icon: "headphones.circle.fill",
                            action: {
                                print("Поддержка")
                            }
                        )
                        
                        // Кнопка оставить отзыв
                        ProfileButton(
                            title: "Оставить отзыв",
                            icon: "star.circle.fill",
                            action: {
                                print("Отзыв")
                            }
                        )
                        
                        // Информация о контактах
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Информация о контактах")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.black)
                            
                            VStack(alignment: .leading, spacing: 14) {
                                ContactRow(icon: "phone.fill", text: "+7 (999) 123-45-67")
                                
                                Divider()
                                    .background(Color.black.opacity(0.1))
                                
                                ContactRow(icon: "envelope.fill", text: "barbershop@example.com")
                                
                                Divider()
                                    .background(Color.black.opacity(0.1))
                                
                                ContactRow(icon: "mappin.and.ellipse", text: "г. Москва, ул. Китай Город д. 1")
                                
                                Divider()
                                    .background(Color.black.opacity(0.1))
                                
                                ContactRow(icon: "clock.fill", text: "Пн-Вс: 10:00 - 22:00")
                            }
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white.opacity(0.75))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                                )
                        )
                        .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
                        
                        Spacer(minLength: 20)
                    }
                    .padding(.horizontal, 20)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Кнопка профиля
struct ProfileButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.black.opacity(0.8))
                    .frame(width: 28)
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.black.opacity(0.4))
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.75))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.black.opacity(0.08), lineWidth: 1)
                    )
            )
            .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
        }
        .scaleEffect(isPressed ? 0.97 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}

// MARK: - Строка контакта
struct ContactRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.black.opacity(0.7))
                .frame(width: 24, height: 24)
            
            Text(text)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.black.opacity(0.85))
                .lineLimit(2)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    ProfileView()
}

