struct GenericDescription: Codable {
    let drugClass: String?
    let indication: String?
    let pharmacology: String?
    let dosage: String?
    let administration: String?
    let interaction: String?
    let contraindications: String?
    let sideEffects: String?
    let pregnancyAndLactation: String?
    let precautions: String?
    let pediatricUsage: String?
    let overdoseEffects: String?
    let storageConditions: String?
    
    enum CodingKeys: String, CodingKey {
        case drugClass = "drug_class"
        case indication = "indication_description"
        case pharmacology = "pharmacology_description"
        case dosage = "dosage_description"
        case administration = "administration_description"
        case interaction = "interaction_description"
        case contraindications = "contraindications_description"
        case sideEffects = "side_effects_description"
        case pregnancyAndLactation = "pregnancy_and_lactation_description"
        case precautions = "precautions_description"
        case pediatricUsage = "pediatric_usage_description"
        case overdoseEffects = "overdose_effects_description"
        case storageConditions = "storage_conditions_description"
    }
}

struct Generic: Codable, Identifiable {
    let id: Int
    let description: GenericDescription

    enum CodingKeys: String, CodingKey {
        case id = "generic_id"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.description = try GenericDescription(from: decoder)
    }
    
    init(id: Int, description: GenericDescription) {
        self.id = id
        self.description = description
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try description.encode(to: encoder)
    }
}
