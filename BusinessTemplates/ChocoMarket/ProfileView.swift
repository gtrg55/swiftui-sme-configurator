//
//  ProfileView.swift
//  ChocoMarket — BusinessTemplates
//
//  Client profile: loyalty points (choco-coins), order history, contacts.
//  Loyalty module is driven by AppConfiguration.activeModules.
//

import SwiftUI

struct ChocoProfileView: View {

    let loyaltyPoints = 1_240

    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "#1A0A00").ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {

                        // Loyalty card
                        loyaltyCard

                        // Menu items
                        VStack(spacing: 10) {
                            ChocoProfileRow(icon: "clock.arrow.circlepath", title: "История заказов")
                            ChocoProfileRow(icon: "bell.fill",              title: "Push-уведомления")
                            ChocoProfileRow(icon: "star.fill",              title: "Оставить отзыв")
                            ChocoProfileRow(icon: "questionmark.circle",    title: "Поддержка")
                        }

                        // Contacts
                        contactsBlock
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 30)
                }
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: Loyalty Card

    private var loyaltyCard: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#3E1C00") ?? .brown, Color(hex: "#1A0A00") ?? .black],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
            .cornerRadius(20)

            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("ChocoMarket")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor((Color(hex: "#C9A84C") ?? .yellow).opacity(0.8))
                    Spacer()
                    Image(systemName: "chocolatebar")
                        .font(.system(size: 20))
                        .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                }

                Spacer()

                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Choco Coins")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.5))
                        Text("\(loyaltyPoints)")
                            .font(.system(size: 36, weight: .black))
                            .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                    }
                    Spacer()
                    Text("Gold Member")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                }
            }
            .padding(20)
        }
        .frame(height: 160)
    }

    // MARK: Contacts

    private var contactsBlock: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Контакты")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)

            VStack(alignment: .leading, spacing: 12) {
                ChocoContactRow(icon: "phone.fill",          text: "+7 (495) 000-00-00")
                Divider().background(Color.white.opacity(0.1))
                ChocoContactRow(icon: "envelope.fill",       text: "hello@chocomarket.ru")
                Divider().background(Color.white.opacity(0.1))
                ChocoContactRow(icon: "mappin.and.ellipse",  text: "г. Москва, Патриаршие пруды")
            }
        }
        .padding(18)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }
}

// MARK: - Profile Row

struct ChocoProfileRow: View {
    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                .frame(width: 28)
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.white)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.3))
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .background(Color.white.opacity(0.05))
        .cornerRadius(14)
    }
}

// MARK: - Contact Row

struct ChocoContactRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor((Color(hex: "#C9A84C") ?? .yellow).opacity(0.7))
                .frame(width: 20)
            Text(text)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.75))
        }
    }
}

#Preview {
    ChocoProfileView()
}
