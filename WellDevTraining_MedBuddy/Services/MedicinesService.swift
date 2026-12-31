import Foundation

protocol MedicinesServiceProtocol {
    func fetchMedicines(page: Int, limit: Int) async -> Result<MedicinesResponse, Error>
    func searchMedicines(brandName: String, page: Int, limit: Int) async -> Result<MedicinesResponse, Error>
    func fetchAlternatives(brandName: String, page: Int, limit: Int) async -> Result<MedicinesResponse, Error>
    func fetchAlternatives(medicineID: String, page: Int, limit: Int) async -> Result<MedicinesResponse, Error>
    func fetchMedicine(id: String) async -> Result<Medicine, Error>
    func fetchGeneric(genericName: String) async -> Result<Generic, Error>
}

class MedicinesService: MedicinesServiceProtocol {
    static let shared = MedicinesService()
    let apiService: APIServiceProtocol
    
    private init(apiService: APIServiceProtocol? = nil) {
        self.apiService = apiService ?? APIService.shared
    }
    
    func fetchMedicines(
        page: Int = 1,
        limit: Int = Constants.Pagination.defaultLimit
    ) async -> Result<MedicinesResponse, Error> {

        return await apiService.request(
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

        return await apiService.request(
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

        return await apiService.request(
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

        return await apiService.request(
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

        return await apiService.request(
            path: ["drugs", id],
            queryItems: []
        )
    }

    func fetchGeneric(
        genericName: String
    ) async -> Result<Generic, Error> {

        return await apiService.request(
            path: ["generics"],
            queryItems: [
                URLQueryItem(name: "generic_name", value: genericName),
                URLQueryItem(name: "markdown", value: "1"),
            ]
        )
    }
}
