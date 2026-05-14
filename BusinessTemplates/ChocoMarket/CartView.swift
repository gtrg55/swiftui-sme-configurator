//
//  CartView.swift
//  ChocoMarket — BusinessTemplates
//
//  Shopping cart screen — shared UX pattern across all e-commerce templates,
//  reskinned with ChocoMarket dark chocolate + gold palette.
//

import SwiftUI

struct ChocoCartView: View {

    @State private var cartItems: [ChocoCartItem] = [
        ChocoCartItem(product: ChocoMarketData.catalog[0], quantity: 2),
        ChocoCartItem(product: ChocoMarketData.catalog[5], quantity: 1),
    ]

    private var total: Double {
        cartItems.reduce(0) { $0 + $1.subtotal }
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "#1A0A00").ignoresSafeArea()

                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("Корзина")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                        Spacer()
                        Text("\(cartItems.count) поз.")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.5))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 16)

                    if cartItems.isEmpty {
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: "bag")
                                .font(.system(size: 48))
                                .foregroundColor(.white.opacity(0.2))
                            Text("Корзина пуста")
                                .foregroundColor(.white.opacity(0.4))
                        }
                        Spacer()
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 12) {
                                ForEach($cartItems) { $item in
                                    ChocoCartRow(item: $item) {
                                        cartItems.removeAll { $0.id == item.id }
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 20)
                        }

                        // Checkout footer
                        VStack(spacing: 14) {
                            Divider().background(Color.white.opacity(0.12))
                            HStack {
                                Text("Итого")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                                Spacer()
                                Text("\(Int(total)) ₽")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
                            }
                            .padding(.horizontal, 20)

                            Button {
                                print("Checkout")
                            } label: {
                                Text("Оформить заказ")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(Color(hex: "#1A0A00") ?? .black)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(Color(hex: "#C9A84C") ?? .yellow)
                                    .cornerRadius(14)
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 30)
                        }
                        .background(Color(hex: "#200D00").opacity(0.95))
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Cart Row

struct ChocoCartRow: View {
    @Binding var item: ChocoCartItem
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white.opacity(0.06))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "photo")
                        .foregroundColor(.white.opacity(0.15))
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(item.product.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                Text(item.product.weight)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.45))
                Text("\(Int(item.subtotal)) ₽")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(hex: "#C9A84C") ?? .yellow)
            }

            Spacer()

            // Quantity stepper
            HStack(spacing: 12) {
                Button {
                    if item.quantity > 1 { item.quantity -= 1 } else { onRemove() }
                } label: {
                    Image(systemName: "minus")
                        .font(.system(size: 12, weight: .bold))
                        .frame(width: 28, height: 28)
                        .background(Color.white.opacity(0.1))
                        .clipShape(Circle())
                        .foregroundColor(.white)
                }

                Text("\(item.quantity)")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(minWidth: 18)

                Button {
                    item.quantity += 1
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .bold))
                        .frame(width: 28, height: 28)
                        .background(Color(hex: "#C9A84C") ?? .yellow)
                        .clipShape(Circle())
                        .foregroundColor(Color(hex: "#1A0A00") ?? .black)
                }
            }
        }
        .padding(14)
        .background(Color.white.opacity(0.05))
        .cornerRadius(14)
    }
}

#Preview {
    ChocoCartView()
}
