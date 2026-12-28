public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCallClientEventLoadingData: Hashable, Sendable, JSON.Coded {
        public var serviceId: String
        public var toolCallId: String
        public var toolName: String
        public var parameters: JSON
        public let state: ElevenLabs.MCPToolCallClientEventLoadingData.State
        public var toolDescription: String?
        public var timestamp: String?

        public init(serviceId: String, toolCallId: String, toolName: String, parameters: JSON, toolDescription: String? = nil, timestamp: String? = nil) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.toolDescription = toolDescription
            self.timestamp = timestamp
            self.state = .loading
        }

        private init(
            serviceId: String,
            toolCallId: String,
            toolName: String,
            parameters: JSON,
            state: ElevenLabs.MCPToolCallClientEventLoadingData.State,
            toolDescription: String?,
            timestamp: String?
        ) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.state = state
            self.toolDescription = toolDescription
            self.timestamp = timestamp
        }
    }
}

extension ElevenLabs.MCPToolCallClientEventLoadingData.State {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolCallClientEventLoadingData {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loading
    }
}
