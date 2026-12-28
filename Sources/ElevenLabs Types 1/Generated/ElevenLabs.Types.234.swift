public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolRequestClientEventData: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var toolCallId: String
        public var toolType: String
        public var eventId: Int64
        public var expectsResponse: Bool
        public var disableInterruptions: Bool
        public var responseTimeoutSecs: Int64
        public var executionMode: String

        public init(toolName: String, toolCallId: String, toolType: String, eventId: Int64, expectsResponse: Bool, disableInterruptions: Bool, responseTimeoutSecs: Int64, executionMode: String) {
            self.toolName = toolName
            self.toolCallId = toolCallId
            self.toolType = toolType
            self.eventId = eventId
            self.expectsResponse = expectsResponse
            self.disableInterruptions = disableInterruptions
            self.responseTimeoutSecs = responseTimeoutSecs
            self.executionMode = executionMode
        }
    }
}
