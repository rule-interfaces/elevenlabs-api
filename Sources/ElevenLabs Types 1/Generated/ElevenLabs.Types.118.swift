public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSummaryMessageModel: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabs.ConversationSummaryMessageModel.Role
        public var message: String

        public init(role: ElevenLabs.ConversationSummaryMessageModel.Role, message: String) {
            self.role = role
            self.message = message
        }
    }
}

extension ElevenLabs.ConversationSummaryMessageModel.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationSummaryMessageModel {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case agent
        case other(String)
    }
}
