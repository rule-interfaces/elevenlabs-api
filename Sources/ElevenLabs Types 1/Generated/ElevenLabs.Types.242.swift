public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResponseFullPayloadClientEventData: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var toolCallId: String
        public var toolType: String
        public var isError: Bool
        public var eventId: Int64
        public var isCalled: Bool
        public var fullToolResult: String
        public var status: ElevenLabs.AgentToolResponseFullPayloadClientEventData.Status
        public var isBlocked: Bool?
        public var truncated: Bool?

        public init(
            toolName: String,
            toolCallId: String,
            toolType: String,
            isError: Bool,
            eventId: Int64,
            isCalled: Bool,
            fullToolResult: String,
            status: ElevenLabs.AgentToolResponseFullPayloadClientEventData.Status,
            isBlocked: Bool? = nil,
            truncated: Bool? = nil
        ) {
            self.toolName = toolName
            self.toolCallId = toolCallId
            self.toolType = toolType
            self.isError = isError
            self.eventId = eventId
            self.isCalled = isCalled
            self.fullToolResult = fullToolResult
            self.status = status
            self.isBlocked = isBlocked
            self.truncated = truncated
        }
    }
}

extension ElevenLabs.AgentToolResponseFullPayloadClientEventData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            case "blocked": .blocked
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .blocked: "blocked"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentToolResponseFullPayloadClientEventData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case blocked
        case skipped
        case other(String)
    }
}
