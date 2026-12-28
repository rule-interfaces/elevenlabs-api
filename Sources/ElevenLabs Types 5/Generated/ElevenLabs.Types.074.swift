public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionCustomerFacingAgentResponse: Hashable, Sendable, JSON.Coded {
        public var isActive: Bool
        public var agentId: String?
        public var config: ElevenLabs.ReceptionCustomerFacingConfigOutput?
        public var deactivatedAtUnix: Int64?
        public var deactivationReason: ElevenLabs.ReceptionCustomerFacingAgentResponse.DeactivationReason?
        public var name: String?
        public var agentExists: Bool?
        public var isTransferAllowed: Bool?
        public var widget: ElevenLabs.ReceptionWidgetAppearance?

        public init(
            isActive: Bool,
            agentId: String? = nil,
            config: ElevenLabs.ReceptionCustomerFacingConfigOutput? = nil,
            deactivatedAtUnix: Int64? = nil,
            deactivationReason: ElevenLabs.ReceptionCustomerFacingAgentResponse.DeactivationReason? = nil,
            name: String? = nil,
            agentExists: Bool? = nil,
            isTransferAllowed: Bool? = nil,
            widget: ElevenLabs.ReceptionWidgetAppearance? = nil
        ) {
            self.isActive = isActive
            self.agentId = agentId
            self.config = config
            self.deactivatedAtUnix = deactivatedAtUnix
            self.deactivationReason = deactivationReason
            self.name = name
            self.agentExists = agentExists
            self.isTransferAllowed = isTransferAllowed
            self.widget = widget
        }
    }
}

extension ElevenLabs.ReceptionCustomerFacingAgentResponse.DeactivationReason {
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

extension ElevenLabs.ReceptionCustomerFacingAgentResponse {
    public enum DeactivationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tierDowngrade
        case user
        case other(String)
    }
}
