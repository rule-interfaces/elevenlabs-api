public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionProduct: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var pricingMode: ElevenLabs.ReceptionProduct.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var price: Double?
        public var isActive: Bool?
        public var orderable: Bool?
        public var allowedFulfillmentTypes: [ElevenLabs.ReceptionProduct.AllowedFulfillmentTypes]?
        public var locationIds: [String]?
        public var stock: [String: Int64]?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(
            name: String,
            id: String,
            pricingMode: ElevenLabs.ReceptionProduct.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            price: Double? = nil,
            isActive: Bool? = nil,
            orderable: Bool? = nil,
            allowedFulfillmentTypes: [ElevenLabs.ReceptionProduct.AllowedFulfillmentTypes]? = nil,
            locationIds: [String]? = nil,
            stock: [String: Int64]? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil
        ) {
            self.name = name
            self.id = id
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.price = price
            self.isActive = isActive
            self.orderable = orderable
            self.allowedFulfillmentTypes = allowedFulfillmentTypes
            self.locationIds = locationIds
            self.stock = stock
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}

extension ElevenLabs.ReceptionProduct.PricingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "quote": .quote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .quote: "quote"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionProduct.AllowedFulfillmentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pickup": .pickup
            case "delivery": .delivery
            case "digital": .digital
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickup: "pickup"
        case .delivery: "delivery"
        case .digital: "digital"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionProduct {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabs.ReceptionProduct {
    public enum AllowedFulfillmentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case delivery
        case digital
        case other(String)
    }
}
