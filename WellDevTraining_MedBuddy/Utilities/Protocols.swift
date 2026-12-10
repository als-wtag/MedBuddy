import Foundation

protocol MedicinesServiceProtocol {
    func fetchMedicines(
        page: Int,
        limit: Int
    ) async -> Result<MedicinesResponse, Error>

    func searchMedicines(
        brandName: String,
        page: Int,
        limit: Int
    ) async -> Result<MedicinesResponse, Error>

    func fetchMedicine(
        id: String
    ) async -> Result<Medicine, Error>
}

protocol GenericsServiceProtocol {
    func fetchGeneric(
        genericName: String
    ) async -> Result<Generic, Error>
}
