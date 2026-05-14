//
//  Models.swift
//  ChocoMarket — BusinessTemplates
//
//  Data models for the niche marketplace (premium chocolate) template.
//  Demonstrates SPL variability: same Core Engine, different domain model.
//

import Foundation

// MARK: - Product

struct ChocoProduct: Identifiable {
    let id = UUID()
    let imageName: String
    let name: String
    let subtitle: String        // short tasting note
    let price: String
    let priceValue: Double
    let category: ChocoCategory
    let cocoa: Int?             // cacao percentage (nil for white/milk blends)
    let weight: String          // e.g. "100 г"
    let isNew: Bool
}

// MARK: - Category

enum ChocoCategory: String, CaseIterable, Identifiable {
    var id: String { rawValue }

    case bitter    = "Горький"
    case milk      = "Молочный"
    case white     = "Белый"
    case giftSets  = "Наборы"
}

// MARK: - Cart Item

struct ChocoCartItem: Identifiable {
    let id = UUID()
    var product: ChocoProduct
    var quantity: Int

    var subtotal: Double { product.priceValue * Double(quantity) }
}
