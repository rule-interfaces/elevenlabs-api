public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolCallClientEventAwaitingApprovalData: Hashable, Sendable, JSON.Coded {
        public var serviceId: String
        public var toolCallId: String
        public var toolName: String
        public var parameters: JSON
        public let state: ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.State
        public var toolDescription: String?
        public var timestamp: String?
        public var approvalTimeoutSecs: Int64?

        public init(serviceId: String, toolCallId: String, toolName: String, parameters: JSON, toolDescription: String? = nil, timestamp: String? = nil, approvalTimeoutSecs: Int64? = nil) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.toolDescription = toolDescription
            self.timestamp = timestamp
            self.approvalTimeoutSecs = approvalTimeoutSecs
            self.state = .awaitingApproval
        }

        private init(
            serviceId: String,
            toolCallId: String,
            toolName: String,
            parameters: JSON,
            state: ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.State,
            toolDescription: String?,
            timestamp: String?,
            approvalTimeoutSecs: Int64?
        ) {
            self.serviceId = serviceId
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.state = state
            self.toolDescription = toolDescription
            self.timestamp = timestamp
            self.approvalTimeoutSecs = approvalTimeoutSecs
        }
    }
}

extension ElevenLabs.MCPToolCallClientEventAwaitingApprovalData.State {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolCallClientEventAwaitingApprovalData {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awaitingApproval = "awaiting_approval"
    }
}
