struct MedicinesResponse: Codable {
    let data: [Medicine]
    let pagination: Pagination
}

struct MedicineResponse: Codable {
    let data: Medicine
}

struct GenericResponse: Codable {
    let data: Generic
}

