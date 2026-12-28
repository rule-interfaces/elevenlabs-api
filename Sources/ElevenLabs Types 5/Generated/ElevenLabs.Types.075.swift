public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionLocationResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var isActive: Bool
        public var address: String?
        public var notes: String?
        public var operatingHours: ElevenLabs.WorkingHours?
        public var customerFacingName: String?
        public var maxConcurrentAppointments: Int64?
        public var deactivatedAtUnix: Int64?
        public var deactivationReason: ElevenLabs.ReceptionLocationResponse.DeactivationReason?

        public init(
            name: String,
            id: String,
            isActive: Bool,
            address: String? = nil,
            notes: String? = nil,
            operatingHours: ElevenLabs.WorkingHours? = nil,
            customerFacingName: String? = nil,
            maxConcurrentAppointments: Int64? = nil,
            deactivatedAtUnix: Int64? = nil,
            deactivationReason: ElevenLabs.ReceptionLocationResponse.DeactivationReason? = nil
        ) {
            self.name = name
            self.id = id
            self.isActive = isActive
            self.address = address
            self.notes = notes
            self.operatingHours = operatingHours
            self.customerFacingName = customerFacingName
            self.maxConcurrentAppointments = maxConcurrentAppointments
            self.deactivatedAtUnix = deactivatedAtUnix
            self.deactivationReason = deactivationReason
        }
    }
}

extension ElevenLabs.ReceptionLocationResponse.DeactivationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tier_downgrade": .tierDowngrade
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tierDowngrade: "tier_downgrade"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionLocationResponse {
    public enum DeactivationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tierDowngrade
        case user
        case other(String)
    }
}
