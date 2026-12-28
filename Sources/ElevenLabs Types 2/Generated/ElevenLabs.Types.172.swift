public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationCallerMessage: Hashable, Sendable, JSON.Coded {
        public var messageId: String
        public var body: String
        public var fromName: String
        public var fromPhone: String
        public var phoneVerified: Bool
        public var label: String
        public var priority: ElevenLabs.ReceptionConversationCallerMessage.Priority
        public var createdAtUnix: Int64

        public init(
            messageId: String,
            body: String,
            fromName: String,
            fromPhone: String,
            phoneVerified: Bool,
            label: String,
            priority: ElevenLabs.ReceptionConversationCallerMessage.Priority,
            createdAtUnix: Int64
        ) {
            self.messageId = messageId
            self.body = body
            self.fromName = fromName
            self.fromPhone = fromPhone
            self.phoneVerified = phoneVerified
            self.label = label
            self.priority = priority
            self.createdAtUnix = createdAtUnix
        }
    }
}

extension ElevenLabs.ReceptionConversationCallerMessage.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "emergency": .emergency
            case "urgent": .urgent
            case "normal": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emergency: "emergency"
        case .urgent: "urgent"
        case .normal: "normal"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationCallerMessage {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emergency
        case urgent
        case normal
        case other(String)
    }
}
