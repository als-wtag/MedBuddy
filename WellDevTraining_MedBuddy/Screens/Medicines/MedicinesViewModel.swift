import Foundation

class MedicinesViewModel {
    var medicines: [Medicine] = []
    var fetchCompletion: (([Medicine]) -> ())?
    var currentPage: Int = 1

    func fetchMedicines(page: Int = 1, limit: Int = 20) {
        Task {
            let result = await APIService.shared.fetchMedicines(page: page, limit: limit)
            switch result {
            case .success(let response):
                fetchCompletion?(response.data)
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    func searchMedicines(brandName: String, page: Int = 1, limit: Int = 20) {
        if brandName == "" {
            fetchMedicines(page: page, limit: limit)
        }
        Task {
            let result = await APIService.shared.searchMedicines(brandName: brandName, page: page, limit: limit)
            switch result {
            case .success(let response):
                fetchCompletion?(response.data)
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    func fetchMedicineById(id: String) async -> Medicine? {
        let res = await APIService.shared.fetchMedicine(id: id)
        switch res {
        case .success(let response):
            return response
        case .failure(let error):
            print(error.localizedDescription)
        }
        return nil
    }
    
    func getMedicineIconImageText(dosageType: String) -> String {
        if dosageType.lowercased().contains("capsule") {
            return "capsule_1"
        }
        if dosageType.lowercased().contains("injection") {
            return "injection_1"
        }
        if dosageType.lowercased().contains("suspension") || dosageType.lowercased().contains("oral solution") {
            return "syrup_1"
        }
        if dosageType.lowercased().contains("drop") {
            return "drop_1"
        }
        if dosageType.lowercased().contains("inhal") {
            return "inhaler_1"
        }
        return "tablet_1"
    }
}
