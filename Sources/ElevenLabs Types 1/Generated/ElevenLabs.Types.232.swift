public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentChatResponsePartClientEventData: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: ElevenLabs.AgentChatResponsePartClientEventData.TypeValue
        public var eventId: Int64
        public var responseId: String

        public init(text: String, type: ElevenLabs.AgentChatResponsePartClientEventData.TypeValue, eventId: Int64, responseId: String) {
            self.text = text
            self.type = type
            self.eventId = eventId
            self.responseId = responseId
        }
    }
}

extension ElevenLabs.AgentChatResponsePartClientEventData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "delta": .delta
            case "stop": .stop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .delta: "delta"
        case .stop: "stop"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentChatResponsePartClientEventData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case delta
        case stop
        case other(String)
    }
}
