//
//  Models.swift
//  BarberService
//
//  Created on 15.11.2025.
//

import Foundation

// MARK: - Модель услуги
struct BarberService: Identifiable {
    let id = UUID()
    let imageName: String
    let name: String
    let price: String
}

