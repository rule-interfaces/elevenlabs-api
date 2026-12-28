public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCallClientEventSuccessData: Hashable, Sendable, JSON.Coded {
        public var serviceId: String
        public var toolCallId: String
        public var toolName: String
        public var parameters: JSON
        public let state: ElevenLabs.MCPToolCallClientEventSuccessData.State
        public var result: [JSON]
        public var toolDescription: String?
        public var timestamp: String?

        public init(serviceId: String, toolCallId: String, toolName: String, parameters: JSON, result: [JSON], toolDescription: String? = nil, timestamp: String? = nil) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.result = result
            self.toolDescription = toolDescription
            self.timestamp = timestamp
            self.state = .success
        }

        private init(
            serviceId: String,
            toolCallId: String,
            toolName: String,
            parameters: JSON,
            state: ElevenLabs.MCPToolCallClientEventSuccessData.State,
            result: [JSON],
            toolDescription: String?,
            timestamp: String?
        ) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.state = state
            self.result = result
            self.toolDescription = toolDescription
            self.timestamp = timestamp
        }
    }
}

extension ElevenLabs.MCPToolCallClientEventSuccessData.State {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolCallClientEventSuccessData {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
