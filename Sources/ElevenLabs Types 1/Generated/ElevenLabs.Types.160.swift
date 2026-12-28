public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryRedactionConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var entities: [ElevenLabs.ConversationHistoryRedactionConfig.Entities]?
        public var excludedDataCollectionIds: [String]?

        public init(enabled: Bool? = nil, entities: [ElevenLabs.ConversationHistoryRedactionConfig.Entities]? = nil, excludedDataCollectionIds: [String]? = nil) {
            self.enabled = enabled
            self.entities = entities
            self.excludedDataCollectionIds = excludedDataCollectionIds
        }
    }
}

extension ElevenLabs.ConversationHistoryRedactionConfig.Entities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "name": .name
            case "name.name_given": .nameNameGiven
            case "name.name_family": .nameNameFamily
            case "name.name_other": .nameNameOther
            case "email_address": .emailAddress
            case "contact_number": .contactNumber
            case "dob": .dob
            case "age": .age
            case "religious_belief": .religiousBelief
            case "political_opinion": .politicalOpinion
            case "sexual_orientation": .sexualOrientation
            case "ethnicity_race": .ethnicityRace
            case "marital_status": .maritalStatus
            case "occupation": .occupation
            case "physical_attribute": .physicalAttribute
            case "language": .language
            case "criminal_record": .criminalRecord
            case "username": .username
            case "password": .password
            case "url": .url
            case "organization": .organization
            case "financial_id": .financialId
            case "financial_id.payment_card": .financialIdPaymentCard
            case "financial_id.payment_card.payment_card_number": .financialIdPaymentCardPaymentCardNumber
            case "financial_id.payment_card.payment_card_expiration_date": .financialIdPaymentCardPaymentCardExpirationDate
            case "financial_id.payment_card.payment_card_cvv": .financialIdPaymentCardPaymentCardCvv
            case "financial_id.bank_account": .financialIdBankAccount
            case "financial_id.bank_account.bank_account_number": .financialIdBankAccountBankAccountNumber
            case "financial_id.bank_account.bank_routing_number": .financialIdBankAccountBankRoutingNumber
            case "financial_id.bank_account.swift_bic_code": .financialIdBankAccountSwiftBicCode
            case "financial_id.financial_id_other": .financialIdFinancialIdOther
            case "location": .location
            case "location.location_address": .locationLocationAddress
            case "location.location_city": .locationLocationCity
            case "location.location_postal_code": .locationLocationPostalCode
            case "location.location_coordinate": .locationLocationCoordinate
            case "location.location_state": .locationLocationState
            case "location.location_country": .locationLocationCountry
            case "location.location_other": .locationLocationOther
            case "date": .date
            case "date_interval": .dateInterval
            case "unique_id": .uniqueId
            case "unique_id.government_issued_id": .uniqueIdGovernmentIssuedId
            case "unique_id.account_number": .uniqueIdAccountNumber
            case "unique_id.vehicle_id": .uniqueIdVehicleId
            case "unique_id.healthcare_number": .uniqueIdHealthcareNumber
            case "unique_id.healthcare_number.medical_record_number": .uniqueIdHealthcareNumberMedicalRecordNumber
            case "unique_id.healthcare_number.health_plan_beneficiary_number": .uniqueIdHealthcareNumberHealthPlanBeneficiaryNumber
            case "unique_id.device_id": .uniqueIdDeviceId
            case "unique_id.unique_id_other": .uniqueIdUniqueIdOther
            case "medical": .medical
            case "medical.medical_condition": .medicalMedicalCondition
            case "medical.medication": .medicalMedication
            case "medical.medical_procedure": .medicalMedicalProcedure
            case "medical.medical_measurement": .medicalMedicalMeasurement
            case "medical.medical_other": .medicalMedicalOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "name"
        case .nameNameGiven: "name.name_given"
        case .nameNameFamily: "name.name_family"
        case .nameNameOther: "name.name_other"
        case .emailAddress: "email_address"
        case .contactNumber: "contact_number"
        case .dob: "dob"
        case .age: "age"
        case .religiousBelief: "religious_belief"
        case .politicalOpinion: "political_opinion"
        case .sexualOrientation: "sexual_orientation"
        case .ethnicityRace: "ethnicity_race"
        case .maritalStatus: "marital_status"
        case .occupation: "occupation"
        case .physicalAttribute: "physical_attribute"
        case .language: "language"
        case .criminalRecord: "criminal_record"
        case .username: "username"
        case .password: "password"
        case .url: "url"
        case .organization: "organization"
        case .financialId: "financial_id"
        case .financialIdPaymentCard: "financial_id.payment_card"
        case .financialIdPaymentCardPaymentCardNumber: "financial_id.payment_card.payment_card_number"
        case .financialIdPaymentCardPaymentCardExpirationDate: "financial_id.payment_card.payment_card_expiration_date"
        case .financialIdPaymentCardPaymentCardCvv: "financial_id.payment_card.payment_card_cvv"
        case .financialIdBankAccount: "financial_id.bank_account"
        case .financialIdBankAccountBankAccountNumber: "financial_id.bank_account.bank_account_number"
        case .financialIdBankAccountBankRoutingNumber: "financial_id.bank_account.bank_routing_number"
        case .financialIdBankAccountSwiftBicCode: "financial_id.bank_account.swift_bic_code"
        case .financialIdFinancialIdOther: "financial_id.financial_id_other"
        case .location: "location"
        case .locationLocationAddress: "location.location_address"
        case .locationLocationCity: "location.location_city"
        case .locationLocationPostalCode: "location.location_postal_code"
        case .locationLocationCoordinate: "location.location_coordinate"
        case .locationLocationState: "location.location_state"
        case .locationLocationCountry: "location.location_country"
        case .locationLocationOther: "location.location_other"
        case .date: "date"
        case .dateInterval: "date_interval"
        case .uniqueId: "unique_id"
        case .uniqueIdGovernmentIssuedId: "unique_id.government_issued_id"
        case .uniqueIdAccountNumber: "unique_id.account_number"
        case .uniqueIdVehicleId: "unique_id.vehicle_id"
        case .uniqueIdHealthcareNumber: "unique_id.healthcare_number"
        case .uniqueIdHealthcareNumberMedicalRecordNumber: "unique_id.healthcare_number.medical_record_number"
        case .uniqueIdHealthcareNumberHealthPlanBeneficiaryNumber: "unique_id.healthcare_number.health_plan_beneficiary_number"
        case .uniqueIdDeviceId: "unique_id.device_id"
        case .uniqueIdUniqueIdOther: "unique_id.unique_id_other"
        case .medical: "medical"
        case .medicalMedicalCondition: "medical.medical_condition"
        case .medicalMedication: "medical.medication"
        case .medicalMedicalProcedure: "medical.medical_procedure"
        case .medicalMedicalMeasurement: "medical.medical_measurement"
        case .medicalMedicalOther: "medical.medical_other"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryRedactionConfig {
    public enum Entities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case nameNameGiven
        case nameNameFamily
        case nameNameOther
        case emailAddress
        case contactNumber
        case dob
        case age
        case religiousBelief
        case politicalOpinion
        case sexualOrientation
        case ethnicityRace
        case maritalStatus
        case occupation
        case physicalAttribute
        case language
        case criminalRecord
        case username
        case password
        case url
        case organization
        case financialId
        case financialIdPaymentCard
        case financialIdPaymentCardPaymentCardNumber
        case financialIdPaymentCardPaymentCardExpirationDate
        case financialIdPaymentCardPaymentCardCvv
        case financialIdBankAccount
        case financialIdBankAccountBankAccountNumber
        case financialIdBankAccountBankRoutingNumber
        case financialIdBankAccountSwiftBicCode
        case financialIdFinancialIdOther
        case location
        case locationLocationAddress
        case locationLocationCity
        case locationLocationPostalCode
        case locationLocationCoordinate
        case locationLocationState
        case locationLocationCountry
        case locationLocationOther
        case date
        case dateInterval
        case uniqueId
        case uniqueIdGovernmentIssuedId
        case uniqueIdAccountNumber
        case uniqueIdVehicleId
        case uniqueIdHealthcareNumber
        case uniqueIdHealthcareNumberMedicalRecordNumber
        case uniqueIdHealthcareNumberHealthPlanBeneficiaryNumber
        case uniqueIdDeviceId
        case uniqueIdUniqueIdOther
        case medical
        case medicalMedicalCondition
        case medicalMedication
        case medicalMedicalProcedure
        case medicalMedicalMeasurement
        case medicalMedicalOther
        case other(String)
    }
}
