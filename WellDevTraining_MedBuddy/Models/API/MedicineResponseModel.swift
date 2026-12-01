struct MedicinesResponse: Codable {
    let data: [Medicine]
    let pagination: Pagination
}
