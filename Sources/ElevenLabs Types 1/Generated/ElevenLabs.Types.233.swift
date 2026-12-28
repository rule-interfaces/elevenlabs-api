public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentReasoningResponsePartClientEventData: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var type: ElevenLabs.AgentReasoningResponsePartClientEventData.TypeValue
        public var eventId: Int64

        public init(text: String, type: ElevenLabs.AgentReasoningResponsePartClientEventData.TypeValue, eventId: Int64) {
            self.text = text
            self.type = type
            self.eventId = eventId
        }
    }
}

extension ElevenLabs.AgentReasoningResponsePartClientEventData.TypeValue {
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

extension ElevenLabs.AgentReasoningResponsePartClientEventData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case delta
        case stop
        case other(String)
    }
}
