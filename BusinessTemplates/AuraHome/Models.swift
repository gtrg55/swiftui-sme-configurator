//
//  Models.swift
//  AURA Home
//
//  Created on 16.11.2025.
//

import Foundation

// MARK: - Модель товара
struct Product: Identifiable {
    let id = UUID()
    let imageName: String
    let name: String
    let price: String
    let category: String
    let description: String
    let priceValue: Double // для расчетов в корзине
}

// MARK: - Модель подборки
struct Collection: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let products: [Product]
    let icon: String
}

