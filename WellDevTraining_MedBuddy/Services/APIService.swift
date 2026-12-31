import Foundation


protocol APIServiceProtocol {
    var baseURL: URL { get }
    func request<T: Decodable>(path: [String], queryItems: [URLQueryItem]) async -> Result<T, Error>
}


class APIService: APIServiceProtocol {

    static let shared = APIService()

    let baseURL = URL(
        string: Environment.apiBaseURL
    )!

    private let session: URLSession

    private init(session: URLSession = .shared) {
        self.session = session
    }

    func request<T: Decodable>(
        path: [String],
        queryItems: [URLQueryItem]
    ) async -> Result<T, Error> {

        var endpoint = baseURL
        for component in path {
            endpoint.appendPathComponent(component)
        }
        
        guard var components = URLComponents(
            url: endpoint,
            resolvingAgainstBaseURL: false
        ) else {
            return .failure(APIError.invalidURL)
        }
        
        if !queryItems.isEmpty {
            components.queryItems = queryItems
            components.percentEncodedQuery = components.percentEncodedQuery?
                .replacingOccurrences(of: "+", with: "%2B")
        }
        
        guard let url = components.url else {
            return .failure(APIError.invalidURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(Environment.apiKey, forHTTPHeaderField: "x-api-key")

        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                return .failure(APIError.invalidResponse)
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                return .failure(
                    APIError.httpError(httpResponse.statusCode)
                )
            }

            let decodedResponse = try JSONDecoder().decode(
                T.self,
                from: data
            )

            return .success(decodedResponse)

        } catch {
            return .failure(error)
        }
    }

    func fetchMedicines(
        page: Int = 1,
        limit: Int = Constants.Pagination.defaultLimit
    ) async -> Result<MedicinesResponse, Error> {

        return await request(
            path: ["drugs"],
            queryItems: [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        )
    }

    func searchMedicines(
        brandName: String,
        page: Int = 1,
        limit: Int = Constants.Pagination.defaultLimit
    ) async -> Result<MedicinesResponse, Error> {

        return await request(
            path: ["drugs", "search"],
            queryItems: [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "brand_name", value: brandName)
            ]
        )
    }

    func fetchAlternatives(
        brandName: String,
        page: Int = 1,
        limit: Int = Constants.Pagination.defaultLimit
    ) async -> Result<MedicinesResponse, Error> {

        return await request(
            path: ["drugs", "alternatives"],
            queryItems: [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "brand_name", value: brandName)
            ]
        )
    }

    func fetchAlternatives(
        medicineID: String,
        page: Int = 1,
        limit: Int = Constants.Pagination.defaultLimit
    ) async -> Result<MedicinesResponse, Error> {

        return await request(
            path: ["drugs", medicineID, "alternatives"],
            queryItems: [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        )
    }
    
    func fetchMedicine(
        id: String
    ) async -> Result<Medicine, Error> {

        return await request(
            path: ["drugs", id],
            queryItems: []
        )
    }

    func fetchGeneric(
        genericName: String
    ) async -> Result<Generic, Error> {

        return await request(
            path: ["generics"],
            queryItems: [
                URLQueryItem(name: "generic_name", value: genericName),
                URLQueryItem(name: "markdown", value: "1"),
            ]
        )
    }
}

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case httpError(Int)
}
