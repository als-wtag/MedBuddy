import Foundation

final class MockMedicinesService {

    private let medicines = mockMedicines
    private let generics = mockGenerics

    func fetchMedicines(
        page: Int,
        limit: Int
    ) async -> Result<MedicinesResponse, Error> {
        await delay()

        return .success(makeResponse(
            medicines: medicines,
            page: page,
            limit: limit
        ))
    }

    func searchMedicines(
        brandName: String,
        page: Int,
        limit: Int
    ) async -> Result<MedicinesResponse, Error> {
        await delay()

        let filtered = medicines.filter {
            $0.brandName.localizedCaseInsensitiveContains(brandName)
        }

        return .success(makeResponse(
            medicines: filtered,
            page: page,
            limit: limit
        ))
    }

    func fetchMedicine(id: String) async -> Result<Medicine, Error> {
        await delay()

        guard let medicine = medicines.first(where: {
            String($0.id ?? -1) == id
        }) else {
            return .failure(MockError.notFound)
        }

        return .success(medicine)
    }

    func fetchGeneric(genericName: String) async -> Result<Generic, Error> {
        await delay()

        guard let generic = generics.first(where: {
            $0.key.localizedCaseInsensitiveCompare(genericName) == .orderedSame
        })?.value else {
            return .failure(MockError.notFound)
        }

        return .success(generic)
    }

    private func makeResponse(
        medicines: [Medicine],
        page: Int,
        limit: Int
    ) -> MedicinesResponse {
        let safePage = max(1, page)
        let safeLimit = max(1, limit)

        let startIndex = (safePage - 1) * safeLimit
        let endIndex = min(startIndex + safeLimit, medicines.count)

        let pageData: [Medicine]

        if startIndex < medicines.count {
            pageData = Array(medicines[startIndex..<endIndex])
        } else {
            pageData = []
        }

        let totalPages = Int(ceil(Double(medicines.count) / Double(safeLimit)))

        return MedicinesResponse(
            data: pageData,
            pagination: Pagination(
                page: safePage,
                limit: safeLimit,
                total: medicines.count,
                totalPages: totalPages,
                hasNextPage: safePage < totalPages,
                hasPreviousPage: safePage > 1
            )
        )
    }

    private func delay() async {
        try? await Task.sleep(for: .milliseconds(500))
    }

    enum MockError: Error {
        case notFound
    }
}

private extension MockMedicinesService {

    static let mockMedicines: [Medicine] = [

        Medicine(
            id: 1001,
            brandName: "Napa",
            type: "Tablet",
            genericName: "Paracetamol",
            dosageForm: "Tablet",
            strength: "500 mg",
            manufacturer: "Beximco Pharmaceuticals Ltd.",
            packageContainer: "Strip",
            packageSize: "10 tablets",
            unitPrice: 1.20
        ),
        Medicine(
            id: 1003,
            brandName: "Seclo",
            type: "Capsule",
            genericName: "Omeprazole",
            dosageForm: "Capsule",
            strength: "20 mg",
            manufacturer: "Healthcare Pharmaceuticals Ltd.",
            packageContainer: "Strip",
            packageSize: "10 capsules",
            unitPrice: 6.00
        ),
        Medicine(
            id: 1006,
            brandName: "Monas",
            type: "Tablet",
            genericName: "Montelukast",
            dosageForm: "Tablet",
            strength: "10 mg",
            manufacturer: "Incepta Pharmaceuticals Ltd.",
            packageContainer: "Strip",
            packageSize: "10 tablets",
            unitPrice: 15.00
        ),
        Medicine(
            id: 1007,
            brandName: "Alatrol",
            type: "Tablet",
            genericName: "Cetirizine Hydrochloride",
            dosageForm: "Tablet",
            strength: "10 mg",
            manufacturer: "Square Pharmaceuticals PLC",
            packageContainer: "Strip",
            packageSize: "10 tablets",
            unitPrice: 2.00
        ),
        Medicine(
            id: 1010,
            brandName: "Maxpro",
            type: "Capsule",
            genericName: "Esomeprazole",
            dosageForm: "Capsule",
            strength: "20 mg",
            manufacturer: "Renata PLC",
            packageContainer: "Strip",
            packageSize: "10 capsules",
            unitPrice: 7.00
        )
    ]
}

private extension MockMedicinesService {

    static let mockGenerics: [String: Generic] = [
        
        "Paracetamol": Generic(
            id: 2001,
            description: GenericDescription(
                drugClass: "Analgesic and Antipyretic",
                indication: "Used for relief of mild to moderate pain and fever.",
                pharmacology: "Acts primarily through central inhibition of prostaglandin synthesis.",
                dosage: "Depends on age, weight and formulation.",
                administration: "Oral administration.",
                interaction: "Interactions may occur with certain anticoagulants and other medicines.",
                contraindications: "Hypersensitivity to paracetamol.",
                sideEffects: "Usually well tolerated. Rarely, allergic reactions and liver toxicity.",
                pregnancyAndLactation: "Consult a healthcare professional.",
                precautions: "Use caution in patients with liver disease.",
                pediatricUsage: "Dosage should be based on body weight.",
                overdoseEffects: "May cause severe liver damage.",
                storageConditions: "Store in a cool and dry place."
            )
        ),

        "Omeprazole": Generic(
            id: 2002,
            description: GenericDescription(
                drugClass: "Proton Pump Inhibitor",
                indication: "Used in acid-related gastrointestinal conditions.",
                pharmacology: "Suppresses gastric acid secretion by inhibiting the proton pump.",
                dosage: "Depends on the condition being treated.",
                administration: "Usually administered orally before meals.",
                interaction: "May interact with medicines such as clopidogrel and certain antifungals.",
                contraindications: "Hypersensitivity to omeprazole.",
                sideEffects: "Headache, abdominal pain, nausea and diarrhea.",
                pregnancyAndLactation: "Consult a healthcare professional.",
                precautions: "Long-term use requires appropriate medical supervision.",
                pediatricUsage: "Use according to age and weight-based recommendations.",
                overdoseEffects: "May cause gastrointestinal and neurological symptoms.",
                storageConditions: "Store below the recommended temperature."
            )
        ),

        "Montelukast": Generic(
            id: 2003,
            description: GenericDescription(
                drugClass: "Leukotriene Receptor Antagonist",
                indication: "Used in asthma management and allergic rhinitis.",
                pharmacology: "Blocks leukotriene receptors involved in inflammation.",
                dosage: "Depends on age and indication.",
                administration: "Administered orally.",
                interaction: "Certain medicines may alter its blood concentration.",
                contraindications: "Hypersensitivity to montelukast.",
                sideEffects: "Headache and abdominal discomfort.",
                pregnancyAndLactation: "Consult a healthcare professional.",
                precautions: "Monitor for mood or behavioral changes.",
                pediatricUsage: "Age-specific formulations are available.",
                overdoseEffects: "May cause abdominal pain, headache and drowsiness.",
                storageConditions: "Store in a dry place."
            )
        ),

        "Cetirizine Hydrochloride": Generic(
            id: 2004,
            description: GenericDescription(
                drugClass: "Antihistamine",
                indication: "Used for allergic rhinitis and urticaria.",
                pharmacology: "Selectively blocks peripheral H1 receptors.",
                dosage: "Depends on age and clinical condition.",
                administration: "Administered orally.",
                interaction: "Alcohol and sedative medicines may increase drowsiness.",
                contraindications: "Hypersensitivity to cetirizine.",
                sideEffects: "Drowsiness, dry mouth and fatigue.",
                pregnancyAndLactation: "Consult a healthcare professional.",
                precautions: "Use caution in renal impairment.",
                pediatricUsage: "Use age-appropriate formulations.",
                overdoseEffects: "May cause drowsiness and restlessness.",
                storageConditions: "Store in a cool, dry place."
            )
        ),

        "Esomeprazole": Generic(
            id: 2005,
            description: GenericDescription(
                drugClass: "Proton Pump Inhibitor",
                indication: "Used for gastroesophageal reflux disease and acid-related disorders.",
                pharmacology: "Inhibits gastric acid secretion through proton pump inhibition.",
                dosage: "Depends on the indication.",
                administration: "Usually taken before meals.",
                interaction: "May interact with certain anticoagulants and antiretroviral medicines.",
                contraindications: "Hypersensitivity to esomeprazole.",
                sideEffects: "Headache, nausea and abdominal discomfort.",
                pregnancyAndLactation: "Consult a healthcare professional.",
                precautions: "Long-term use requires medical supervision.",
                pediatricUsage: "Age-specific dosing applies.",
                overdoseEffects: "May cause gastrointestinal symptoms.",
                storageConditions: "Store in a cool and dry place."
            )
        )
    ]
}

