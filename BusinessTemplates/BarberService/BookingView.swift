//
//  BookingView.swift
//  BarberService
//
//  Created on 15.11.2025.
//

import SwiftUI

struct BookingView: View {
    // Зашитый массив услуг
    let services: [BarberService] = [
        BarberService(imageName: "photo1", name: "Стрижка", price: "2000 ₽"),
        BarberService(imageName: "photo2", name: "Бритье бороды", price: "1500 ₽"),
        BarberService(imageName: "photo3", name: "Укладка волос", price: "1200 ₽"),
        BarberService(imageName: "photo4", name: "Комплексный уход", price: "3500 ₽")
    ]
    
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
                
                VStack(spacing: 0) {
                    // Заголовок
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Добрый день, Никита")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.black)
                            
                            HStack(spacing: 6) {
                                Image(systemName: "calendar")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.black.opacity(0.6))
                                
                                Text("СБ, 26 ноября")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.black.opacity(0.65))
                            }
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 24)
                    
                    // Список услуг
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {
                            ForEach(services) { service in
                                ServiceCardView(service: service)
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

// MARK: - Карточка услуги
struct ServiceCardView: View {
    let service: BarberService
    @State private var isPressed = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Изображение услуги
            Image(service.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 200)
                .clipped()
            
            // Информация об услуге
            VStack(spacing: 15) {
                Text(service.name)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                HStack(spacing: 12) {
                    // Блок с ценой
                    HStack(spacing: 8) {
                        Image(systemName: "rublesign.circle.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.black.opacity(0.7))
                        
                        Text(service.price)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.white.opacity(0.6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.black.opacity(0.1), lineWidth: 1)
                            )
                    )
                    
                    // Кнопка записаться (премиум стиль)
                    Button(action: {
                        print("Запись на \(service.name)")
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "calendar.badge.plus")
                                .font(.system(size: 15, weight: .semibold))
                            
                            Text("Записаться")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 0.2, green: 0.2, blue: 0.2),
                                    Color(red: 0.35, green: 0.35, blue: 0.35)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(10)
                        .shadow(color: Color.black.opacity(0.3), radius: 4, x: 0, y: 2)
                    }
                    .scaleEffect(isPressed ? 0.96 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
                    .simultaneousGesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in isPressed = true }
                            .onEnded { _ in isPressed = false }
                    )
                }
            }
            .padding(16)
            .background(Color(red: 0.99, green: 0.99, blue: 0.99).opacity(0.9))
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 5)
    }
}

#Preview {
    BookingView()
}

