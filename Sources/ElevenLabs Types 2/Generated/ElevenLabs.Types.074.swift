public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionPhoneAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isActive: Bool
        public var acceptsPublicCalls: Bool
        public var phoneNumber: String?
        public var isByo: Bool?
        public var provider: ElevenLabs.ReceptionPhoneAssignment.Provider?
        public var nanpAreaCode: Int64?
        public var customerFacingAgentId: String?
        public var deactivatedAtUnix: Int64?
        public var deactivationReason: ElevenLabs.ReceptionPhoneAssignment.DeactivationReason?
        public var regulatoryStatus: ElevenLabs.ReceptionPhoneAssignment.RegulatoryStatus?
        public var regulatoryNumberType: ElevenLabs.ReceptionPhoneAssignment.RegulatoryNumberType?
        public var regulatoryCountry: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(
            id: String,
            isActive: Bool,
            acceptsPublicCalls: Bool,
            phoneNumber: String? = nil,
            isByo: Bool? = nil,
            provider: ElevenLabs.ReceptionPhoneAssignment.Provider? = nil,
            nanpAreaCode: Int64? = nil,
            customerFacingAgentId: String? = nil,
            deactivatedAtUnix: Int64? = nil,
            deactivationReason: ElevenLabs.ReceptionPhoneAssignment.DeactivationReason? = nil,
            regulatoryStatus: ElevenLabs.ReceptionPhoneAssignment.RegulatoryStatus? = nil,
            regulatoryNumberType: ElevenLabs.ReceptionPhoneAssignment.RegulatoryNumberType? = nil,
            regulatoryCountry: String? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil
        ) {
            self.id = id
            self.isActive = isActive
            self.acceptsPublicCalls = acceptsPublicCalls
            self.phoneNumber = phoneNumber
            self.isByo = isByo
            self.provider = provider
            self.nanpAreaCode = nanpAreaCode
            self.customerFacingAgentId = customerFacingAgentId
            self.deactivatedAtUnix = deactivatedAtUnix
            self.deactivationReason = deactivationReason
            self.regulatoryStatus = regulatoryStatus
            self.regulatoryNumberType = regulatoryNumberType
            self.regulatoryCountry = regulatoryCountry
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}

extension ElevenLabs.ReceptionPhoneAssignment.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "sip_trunk": .sipTrunk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .sipTrunk: "sip_trunk"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionPhoneAssignment.DeactivationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tier_downgrade": .tierDowngrade
            case "no_entitlement": .noEntitlement
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tierDowngrade: "tier_downgrade"
        case .noEntitlement: "no_entitlement"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionPhoneAssignment.RegulatoryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "held": .held
            case "approved": .approved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .held: "held"
        case .approved: "approved"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionPhoneAssignment.RegulatoryNumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "mobile": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .mobile: "mobile"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionPhoneAssignment {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case sipTrunk
        case other(String)
    }
}

extension ElevenLabs.ReceptionPhoneAssignment {
    public enum DeactivationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tierDowngrade
        case noEntitlement
        case user
        case other(String)
    }
}

extension ElevenLabs.ReceptionPhoneAssignment {
    public enum RegulatoryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case held
        case approved
        case other(String)
    }
}

extension ElevenLabs.ReceptionPhoneAssignment {
    public enum RegulatoryNumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case mobile
        case other(String)
    }
}
