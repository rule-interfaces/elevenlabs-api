public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerChannelPoolAllowance: Hashable, Sendable, JSON.Coded {
        public var channels: [ElevenLabs.ResellerChannelPoolAllowance.Channels]
        public var includedUnits: Double

        public init(channels: [ElevenLabs.ResellerChannelPoolAllowance.Channels], includedUnits: Double) {
            self.channels = channels
            self.includedUnits = includedUnits
        }
    }
}

extension ElevenLabs.ResellerChannelPoolAllowance.Channels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone": .phone
            case "web_voice": .webVoice
            case "human_first": .humanFirst
            case "chat_message": .chatMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "phone"
        case .webVoice: "web_voice"
        case .humanFirst: "human_first"
        case .chatMessage: "chat_message"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResellerChannelPoolAllowance {
    public enum Channels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case webVoice
        case humanFirst
        case chatMessage
        case other(String)
    }
}
