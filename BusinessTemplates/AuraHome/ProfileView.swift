//
//  ProfileView.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import SwiftUI

struct ProfileView: View {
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
                            Text("Профиль")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                            
                            Spacer()
                            
                            // Настройки
                            Button(action: {
                                print("Настройки")
                            }) {
                                Image(systemName: "gearshape.fill")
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
                        
                        // Карточка профиля
                        VStack(spacing: 16) {
                            // Аватар
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 0.85, green: 0.6, blue: 0.7),
                                                Color(red: 0.75, green: 0.5, blue: 0.6)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 100, height: 100)
                                
                                Image(systemName: "person.fill")
                                    .font(.system(size: 45))
                                    .foregroundColor(.white)
                            }
                            
                            VStack(spacing: 6) {
                                Text("Анна Иванова")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                                
                                Text("anna.ivanova@example.com")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
                            }
                            
                            // Статистика
                            HStack(spacing: 20) {
                                StatItem(title: "Заказов", value: "12")
                                
                                Divider()
                                    .frame(height: 40)
                                    .background(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.3))
                                
                                StatItem(title: "Избранное", value: "24")
                                
                                Divider()
                                    .frame(height: 40)
                                    .background(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.3))
                                
                                StatItem(title: "Бонусы", value: "1500")
                            }
                            .padding(.top, 8)
                        }
                        .padding(24)
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.white.opacity(0.8))
                                .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.25), radius: 12, x: 0, y: 6)
                        )
                        .padding(.horizontal, 20)
                        
                        // Меню действий
                        VStack(spacing: 12) {
                            ProfileMenuItem(
                                icon: "bag.fill",
                                title: "Мои заказы",
                                action: { print("Мои заказы") }
                            )
                            
                            ProfileMenuItem(
                                icon: "heart.fill",
                                title: "Избранное",
                                action: { print("Избранное") }
                            )
                            
                            ProfileMenuItem(
                                icon: "gift.fill",
                                title: "Программа лояльности",
                                action: { print("Программа лояльности") }
                            )
                            
                            ProfileMenuItem(
                                icon: "location.fill",
                                title: "Адреса доставки",
                                action: { print("Адреса доставки") }
                            )
                            
                            ProfileMenuItem(
                                icon: "bell.fill",
                                title: "Уведомления",
                                action: { print("Уведомления") }
                            )
                            
                            ProfileMenuItem(
                                icon: "questionmark.circle.fill",
                                title: "Помощь и поддержка",
                                action: { print("Помощь и поддержка") }
                            )
                        }
                        .padding(.horizontal, 20)
                        
                        Spacer(minLength: 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Элемент статистики
struct StatItem: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 6) {
            Text(value)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
            
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5).opacity(0.7))
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Пункт меню профиля
struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7))
                    .frame(width: 28)
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color(red: 0.6, green: 0.4, blue: 0.5))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.5))
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.8))
                    .shadow(color: Color(red: 0.85, green: 0.6, blue: 0.7).opacity(0.2), radius: 8, x: 0, y: 4)
            )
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

#Preview {
    ProfileView()
}

