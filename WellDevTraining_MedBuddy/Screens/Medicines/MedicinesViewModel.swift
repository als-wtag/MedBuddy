import Foundation

class MedicinesViewModel {
    var medicines: [Medicine] = []
    private(set) var pagination: Pagination?
    private(set) var isLoading = false
    private(set) var currentQuery = ""
    private var requestID = 0
    var currentPage: Int {
        (pagination?.page ?? 0) + 1
    }
    var hasMorePages: Bool {
        pagination?.hasNextPage ?? true
    }
    var fetchCompletion: (() -> Void)?
    var onResultsReset: (() -> Void)?

    func fetchMedicines() {
        currentQuery = ""
        fetchNextPage()
    }

    func searchMedicines(brandName: String) {
        let query = brandName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard query != currentQuery else { return }
        currentQuery = query
        resetPagination()
        onResultsReset?()
        fetchNextPage()
    }

    func fetchNextPage() {
        guard !isLoading, hasMorePages else { return }
        isLoading = true
        let page = currentPage
        let query = currentQuery
        requestID += 1
        let currentRequestID = requestID
        
        Task {
            let result: Result<MedicinesResponse, Error>
            if query.isEmpty {
                result = await APIService.shared.fetchMedicines(
                    page: page,
                    limit: 20
                )
            } else {
                result = await APIService.shared.searchMedicines(
                    brandName: query,
                    page: page,
                    limit: 20
                )
            }

            guard currentRequestID == requestID else { return }
            switch result {
            case .success(let response):
                medicines.append(contentsOf: response.data)
                pagination = response.pagination
            case .failure(let error):
                print(error.localizedDescription)
            }
            isLoading = false
            fetchCompletion?()
        }
    }

    func resetPagination() {
        requestID += 1
        isLoading = false
        medicines.removeAll()
        pagination = nil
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
    
    func compressGenericName(_ input: String, maxLength: Int, wordLength: Int = 4) -> String {
        let cleanedInput = input
            .replacingOccurrences(of: "\\s*\\[[^\\]]*\\]", with: "", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard cleanedInput.count > maxLength else {
            return cleanedInput
        }
        
        let tokens = cleanedInput
            .split(separator: "+")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        guard !tokens.isEmpty else { return cleanedInput }
        
        let compressedTokens = tokens.enumerated().map { index, token -> String in
            if index == 0 { return token }
            let words = token.split(whereSeparator: { $0.isWhitespace })
            let compressedWords = words.map { word -> String in
                word.count > wordLength ? "\(word.prefix(wordLength))." : String(word)
            }
            return compressedWords.joined(separator: " ")
        }
        return compressedTokens.joined(separator: " + ")
    }
}
