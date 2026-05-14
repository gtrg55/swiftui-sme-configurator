//
//  ConfigurationManager.swift
//  swiftui-sme-configurator / AppCore
//
//  Loads AppConfiguration from two sources (priority order):
//  1. Remote API — fetches tenant config from PostgREST /app_configs endpoint (production)
//  2. Bundle JSON — reads a local *.json file embedded at build time (MVP / demo)
//
//  After loading, selects the matching Business Template and publishes
//  the configuration to the SwiftUI environment.
//

import SwiftUI
import Combine

// MARK: - ConfigurationManager

@MainActor
final class ConfigurationManager: ObservableObject {

    // MARK: Published State

    @Published private(set) var configuration: AppConfiguration?
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var error: ConfigurationError?

    // MARK: - Load from App Bundle (MVP / Demo)

    /// Loads a JSON config file embedded in the app bundle.
    /// File name should match the pattern: <business_id>_config.json
    func loadFromBundle(fileName: String) {
        isLoading = true
        defer { isLoading = false }

        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            error = .fileNotFound(fileName)
            return
        }

        do {
            let data = try Data(contentsOf: url)
            configuration = try JSONDecoder.configured.decode(AppConfiguration.self, from: data)
            error = nil
        } catch {
            self.error = .decodingFailed(error.localizedDescription)
        }
    }

    // MARK: - Load from Remote API (Production)

    /// Fetches tenant config from the PostgREST backend.
    /// Endpoint: GET {apiBaseUrl}/app_configs?id=eq.{businessId}
    func loadFromRemote(apiBaseUrl: String, businessId: String) async {
        isLoading = true
        defer { isLoading = false }

        let urlString = "\(apiBaseUrl)/app_configs?id=eq.\(businessId)&limit=1"
        guard let url = URL(string: urlString) else {
            error = .invalidURL(urlString)
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                error = .serverError((response as? HTTPURLResponse)?.statusCode ?? -1)
                return
            }
            let configs = try JSONDecoder.configured.decode([AppConfiguration].self, from: data)
            guard let first = configs.first else {
                error = .notFound(businessId)
                return
            }
            configuration = first
            error = nil
        } catch {
            self.error = .networkFailed(error.localizedDescription)
        }
    }

    // MARK: - Template Router

    /// Returns the SwiftUI root view for the active business template.
    /// This is where Application Engineering variability is resolved at runtime.
    @ViewBuilder
    func resolvedTemplateView() -> some View {
        if let config = configuration {
            switch config.businessType {
            case .barberService:
                // BusinessTemplates/BarberService — appointment booking flow
                BarberServiceRootView()
                    .environmentObject(config as AnyObject as! AppConfiguration)
            case .ecommerce:
                // BusinessTemplates/AuraHome — product catalog + cart
                AuraHomeRootView()
                    .environmentObject(config as AnyObject as! AppConfiguration)
            case .nicheMarket:
                // BusinessTemplates/ChocoMarket — niche marketplace
                ChocoMarketRootView()
                    .environmentObject(config as AnyObject as! AppConfiguration)
            }
        } else {
            ProgressView("Loading configuration…")
        }
    }
}

// MARK: - Configuration Errors

enum ConfigurationError: LocalizedError {
    case fileNotFound(String)
    case decodingFailed(String)
    case invalidURL(String)
    case serverError(Int)
    case notFound(String)
    case networkFailed(String)

    var errorDescription: String? {
        switch self {
        case .fileNotFound(let name):    return "Bundle file not found: \(name).json"
        case .decodingFailed(let msg):   return "JSON decoding error: \(msg)"
        case .invalidURL(let url):       return "Invalid URL: \(url)"
        case .serverError(let code):     return "Server returned HTTP \(code)"
        case .notFound(let id):          return "No configuration found for business id: \(id)"
        case .networkFailed(let msg):    return "Network error: \(msg)"
        }
    }
}

// MARK: - JSON Decoder Helper

private extension JSONDecoder {
    static let configured: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }()
}
