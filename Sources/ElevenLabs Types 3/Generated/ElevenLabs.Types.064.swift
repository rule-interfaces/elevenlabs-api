public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionService: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var variants: [ElevenLabs.ReceptionServiceVariant]
        public var id: String
        public var durationMinutes: Int64
        public var pricingMode: ElevenLabs.ReceptionService.PricingMode?
        public var intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]?
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var kind: ElevenLabs.ReceptionService.Kind?
        public var bufferMinutes: Int64?
        public var serviceLocation: ElevenLabs.ReceptionService.ServiceLocation?
        public var addOns: [ElevenLabs.ReceptionAddOn]?
        public var maxParticipants: Int64?
        public var capacity: Int64?
        public var isActive: Bool?
        public var anyStaffMember: Bool?
        public var staffIds: [String]?
        public var assetIds: [String]?
        public var advanceBookingMinutes: Int64?
        public var locationIds: [String]?
        public var displayOnBookingPage: Bool?
        public var travelMinutes: Int64?
        public var travelBefore: Bool?
        public var travelAfter: Bool?
        public var promotions: [ElevenLabs.ReceptionServicePromotion]?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?
        public var price: Double?

        public init(
            name: String,
            variants: [ElevenLabs.ReceptionServiceVariant],
            id: String,
            durationMinutes: Int64,
            pricingMode: ElevenLabs.ReceptionService.PricingMode? = nil,
            intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            kind: ElevenLabs.ReceptionService.Kind? = nil,
            bufferMinutes: Int64? = nil,
            serviceLocation: ElevenLabs.ReceptionService.ServiceLocation? = nil,
            addOns: [ElevenLabs.ReceptionAddOn]? = nil,
            maxParticipants: Int64? = nil,
            capacity: Int64? = nil,
            isActive: Bool? = nil,
            anyStaffMember: Bool? = nil,
            staffIds: [String]? = nil,
            assetIds: [String]? = nil,
            advanceBookingMinutes: Int64? = nil,
            locationIds: [String]? = nil,
            displayOnBookingPage: Bool? = nil,
            travelMinutes: Int64? = nil,
            travelBefore: Bool? = nil,
            travelAfter: Bool? = nil,
            promotions: [ElevenLabs.ReceptionServicePromotion]? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil,
            price: Double? = nil
        ) {
            self.name = name
            self.variants = variants
            self.id = id
            self.durationMinutes = durationMinutes
            self.pricingMode = pricingMode
            self.intakeQuestions = intakeQuestions
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.kind = kind
            self.bufferMinutes = bufferMinutes
            self.serviceLocation = serviceLocation
            self.addOns = addOns
            self.maxParticipants = maxParticipants
            self.capacity = capacity
            self.isActive = isActive
            self.anyStaffMember = anyStaffMember
            self.staffIds = staffIds
            self.assetIds = assetIds
            self.advanceBookingMinutes = advanceBookingMinutes
            self.locationIds = locationIds
            self.displayOnBookingPage = displayOnBookingPage
            self.travelMinutes = travelMinutes
            self.travelBefore = travelBefore
            self.travelAfter = travelAfter
            self.promotions = promotions
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.price = price
        }
    }
}

extension ElevenLabs.ReceptionService.PricingMode {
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

extension ElevenLabs.ReceptionService.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "rental": .rental
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .rental: "rental"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionService.ServiceLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .customer: "customer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionService {
    public enum PricingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case quote
        case other(String)
    }
}

extension ElevenLabs.ReceptionService {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case rental
        case group
        case other(String)
    }
}

extension ElevenLabs.ReceptionService {
    public enum ServiceLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case customer
        case other(String)
    }
}
