public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolCallClientEventData: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var toolCallId: String
        public var parameters: JSON
        public var eventId: Int64
        public var expectsResponse: Bool

        public init(toolName: String, toolCallId: String, parameters: JSON, eventId: Int64, expectsResponse: Bool) {
            self.toolName = toolName
            self.toolCallId = toolCallId
            self.parameters = parameters
            self.eventId = eventId
            self.expectsResponse = expectsResponse
        }
    }
}
