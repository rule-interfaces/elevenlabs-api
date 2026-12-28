public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationUsage: Hashable, Sendable, JSON.Coded {
        public var channels: [ElevenLabs.ResellerChannelUsage]
        public var llmTokens: [ElevenLabs.ResellerLLMTokenUsage]
        public var state: ElevenLabs.ReceptionConversationUsage.State?

        public init(channels: [ElevenLabs.ResellerChannelUsage], llmTokens: [ElevenLabs.ResellerLLMTokenUsage], state: ElevenLabs.ReceptionConversationUsage.State? = nil) {
            self.channels = channels
            self.llmTokens = llmTokens
            self.state = state
        }
    }
}

extension ElevenLabs.ReceptionConversationUsage.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "within_allowance": .withinAllowance
            case "overage": .overage
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .withinAllowance: "within_allowance"
        case .overage: "overage"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationUsage {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case withinAllowance
        case overage
        case stopped
        case other(String)
    }
}
