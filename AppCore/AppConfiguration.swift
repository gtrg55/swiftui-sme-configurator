//
//  AppConfiguration.swift
//  swiftui-sme-configurator / AppCore
//
//  Central configuration model implementing the SPL principle:
//  View = f(Configuration)
//
//  One immutable Core Engine + JSON config → unique branded iOS app.
//  Conforms to Codable for automatic JSON ↔ Swift bridging (FR1).
//

import SwiftUI

// MARK: - Root Configuration Object

/// Single source of truth for every generated iOS application.
/// Loaded once at startup by ConfigurationManager and injected
/// into the SwiftUI environment via @EnvironmentObject.
struct AppConfiguration: Codable, Identifiable {

    // MARK: Business Identity
    let id: String                   // UUID identifying the SME tenant
    let businessType: BusinessType   // Selects the Business Template to mount
    let brandName: String            // Displayed in nav bars and splash screen
    let tagline: String              // Short brand slogan

    // MARK: Visual Brand
    let brandColor: String           // Primary hex color, e.g. "#1A1A1A"
    let accentColor: String          // Highlight / CTA hex color
    let logoUrl: String?             // Remote URL; nil → use SF Symbol fallback

    // MARK: Contact & Location
    let contactPhone: String
    let contactAddress: String
    let websiteUrl: String?

    // MARK: Feature Modules (Application Engineering variability points)
    let activeModules: [AppModule]

    // MARK: Backend
    let apiBaseUrl: String           // PostgREST endpoint for this tenant

    // MARK: - Business Type Enum (selects Business Template)

    enum BusinessType: String, Codable, CaseIterable {
        case barberService  = "barber_service"
        case ecommerce      = "ecommerce"
        case nicheMarket    = "niche_market"

        var displayName: String {
            switch self {
            case .barberService: return "Service Booking"
            case .ecommerce:     return "E-Commerce Store"
            case .nicheMarket:   return "Niche Marketplace"
            }
        }
    }

    // MARK: - Feature Module Enum

    enum AppModule: String, Codable, CaseIterable {
        case booking              = "booking"
        case catalog              = "catalog"
        case cart                 = "cart"
        case loyaltyProgram       = "loyalty_program"
        case pushNotifications    = "push_notifications"
        case staffProfiles        = "staff_profiles"
        case productReviews       = "product_reviews"
    }

    // MARK: - Computed Helpers

    var primaryColor: Color {
        Color(hex: brandColor) ?? .black
    }

    var highlightColor: Color {
        Color(hex: accentColor) ?? .blue
    }

    func has(_ module: AppModule) -> Bool {
        activeModules.contains(module)
    }
}

// MARK: - Color hex initializer

extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.hasPrefix("#") ? String(hexSanitized.dropFirst()) : hexSanitized

        var rgb: UInt64 = 0
        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

        let r = Double((rgb & 0xFF0000) >> 16) / 255
        let g = Double((rgb & 0x00FF00) >> 8)  / 255
        let b = Double(rgb & 0x0000FF)          / 255

        self.init(red: r, green: g, blue: b)
    }
}
