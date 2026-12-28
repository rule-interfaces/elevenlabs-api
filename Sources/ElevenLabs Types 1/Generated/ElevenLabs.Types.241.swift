public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCallClientEventFailureData: Hashable, Sendable, JSON.Coded {
        public var serviceId: String
        public var toolCallId: String
        public var toolName: String
        public var parameters: JSON
        public let state: ElevenLabs.MCPToolCallClientEventFailureData.State
        public var errorMessage: String
        public var toolDescription: String?
        public var timestamp: String?

        public init(serviceId: String, toolCallId: String, toolName: String, parameters: JSON, errorMessage: String, toolDescription: String? = nil, timestamp: String? = nil) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.errorMessage = errorMessage
            self.toolDescription = toolDescription
            self.timestamp = timestamp
            self.state = .failure
        }

        private init(
            serviceId: String,
            toolCallId: String,
            toolName: String,
            parameters: JSON,
            state: ElevenLabs.MCPToolCallClientEventFailureData.State,
            errorMessage: String,
            toolDescription: String?,
            timestamp: String?
        ) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.state = state
            self.errorMessage = errorMessage
            self.toolDescription = toolDescription
            self.timestamp = timestamp
        }
    }
}

extension ElevenLabs.MCPToolCallClientEventFailureData.State {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolCallClientEventFailureData {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}
