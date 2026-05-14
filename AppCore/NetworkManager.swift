//
//  NetworkManager.swift
//  swiftui-sme-configurator / AppCore
//
//  Singleton network layer shared by all Business Templates.
//  Handles authenticated REST requests to the PostgREST / Supabase-compatible backend.
//
//  MVP note: concrete endpoints are stubbed.
//  Production: replace baseURL with the tenant's apiBaseUrl from AppConfiguration.
//

import Foundation

// MARK: - NetworkManager

final class NetworkManager {

    static let shared = NetworkManager()
    private init() {}

    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 15
        config.timeoutIntervalForResource = 30
        return URLSession(configuration: config)
    }()

    // JWT token injected after auth (Supabase-compatible auth flow)
    var authToken: String?

    // MARK: - Generic GET

    func get<T: Decodable>(
        baseURL: String,
        path: String,
        queryItems: [URLQueryItem] = []
    ) async throws -> T {
        var components = URLComponents(string: baseURL + path)
        components?.queryItems = queryItems.isEmpty ? nil : queryItems

        guard let url = components?.url else {
            throw NetworkError.invalidURL(baseURL + path)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        if let token = authToken {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        let (data, response) = try await session.data(for: request)
        try validate(response: response)
        return try JSONDecoder.snakeCased.decode(T.self, from: data)
    }

    // MARK: - Generic POST

    func post<Body: Encodable, Response: Decodable>(
        baseURL: String,
        path: String,
        body: Body
    ) async throws -> Response {
        guard let url = URL(string: baseURL + path) else {
            throw NetworkError.invalidURL(baseURL + path)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        if let token = authToken {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        request.httpBody = try JSONEncoder.snakeCased.encode(body)

        let (data, response) = try await session.data(for: request)
        try validate(response: response)
        return try JSONDecoder.snakeCased.decode(Response.self, from: data)
    }

    // MARK: - Response Validation

    private func validate(response: URLResponse) throws {
        guard let http = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        guard 200..<300 ~= http.statusCode else {
            throw NetworkError.httpError(http.statusCode)
        }
    }
}

// MARK: - Network Errors

enum NetworkError: LocalizedError {
    case invalidURL(String)
    case invalidResponse
    case httpError(Int)
    case decodingError(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL(let url):     return "Invalid URL: \(url)"
        case .invalidResponse:         return "Received a non-HTTP response"
        case .httpError(let code):     return "HTTP error \(code)"
        case .decodingError(let msg):  return "Decoding failed: \(msg)"
        }
    }
}

// MARK: - Coder Helpers

private extension JSONDecoder {
    static let snakeCased: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        return d
    }()
}

private extension JSONEncoder {
    static let snakeCased: JSONEncoder = {
        let e = JSONEncoder()
        e.keyEncodingStrategy = .convertToSnakeCase
        return e
    }()
}

// MARK: - Endpoint Stubs (replace with real paths in production)

extension NetworkManager {

    // Catalogue of products/services for this tenant
    func fetchCatalog(baseURL: String, businessId: String) async throws -> [CatalogItem] {
        try await get(
            baseURL: baseURL,
            path: "/services_products",
            queryItems: [URLQueryItem(name: "business_id", value: "eq.\(businessId)")]
        )
    }

    // Client loyalty balance
    func fetchLoyaltyBalance(baseURL: String, clientId: String) async throws -> LoyaltyBalance {
        try await get(
            baseURL: baseURL,
            path: "/loyalty_points_log",
            queryItems: [
                URLQueryItem(name: "client_id", value: "eq.\(clientId)"),
                URLQueryItem(name: "select", value: "points_delta.sum()")
            ]
        )
    }
}

// MARK: - Shared Model Stubs

struct CatalogItem: Codable, Identifiable {
    let id: String
    let name: String
    let price: Double
    let imageUrl: String?
    let category: String
}

struct LoyaltyBalance: Codable {
    let totalPoints: Int
}
