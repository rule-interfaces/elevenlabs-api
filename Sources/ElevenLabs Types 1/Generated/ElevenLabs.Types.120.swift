import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolCallRequiredAction: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ClientToolCallRequiredAction.TypeValue.clientToolCall)
        public let type: ElevenLabs.ClientToolCallRequiredAction.TypeValue
        public var toolCallId: String
        public var toolName: String
        public var parameters: JSON

        public init(toolCallId: String, toolName: String, parameters: JSON) {
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
            self.type = .clientToolCall
        }

        private init(type: ElevenLabs.ClientToolCallRequiredAction.TypeValue, toolCallId: String, toolName: String, parameters: JSON) {
            self.type = type
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.parameters = parameters
        }
    }
}

extension ElevenLabs.ClientToolCallRequiredAction.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ClientToolCallRequiredAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientToolCall = "client_tool_call"
    }
}
