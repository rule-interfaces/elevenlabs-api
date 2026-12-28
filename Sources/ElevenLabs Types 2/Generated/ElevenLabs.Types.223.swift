public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SMSConversationInfo: Hashable, Sendable, JSON.Coded {
        public var direction: ElevenLabs.SMSConversationInfo.Direction
        public var smsUserPhoneNumber: String
        public var phoneNumberId: String?
        public var agentPhoneNumber: String?

        public init(direction: ElevenLabs.SMSConversationInfo.Direction, smsUserPhoneNumber: String, phoneNumberId: String? = nil, agentPhoneNumber: String? = nil) {
            self.direction = direction
            self.smsUserPhoneNumber = smsUserPhoneNumber
            self.phoneNumberId = phoneNumberId
            self.agentPhoneNumber = agentPhoneNumber
        }
    }
}

extension ElevenLabs.SMSConversationInfo.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMSConversationInfo {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}
