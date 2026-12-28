import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolRequestStreamedEvent: Hashable, Sendable, JSON.Coded {
        public var agentToolRequest: ElevenLabs.AgentToolRequestClientEventData
        @Absent(ElevenLabs.AgentToolRequestStreamedEvent.TypeValue.agentToolRequest)
        public let type: ElevenLabs.AgentToolRequestStreamedEvent.TypeValue

        public init(agentToolRequest: ElevenLabs.AgentToolRequestClientEventData) {
            self.agentToolRequest = agentToolRequest
            self.type = .agentToolRequest
        }

        private init(agentToolRequest: ElevenLabs.AgentToolRequestClientEventData, type: ElevenLabs.AgentToolRequestStreamedEvent.TypeValue) {
            self.agentToolRequest = agentToolRequest
            self.type = type
        }
    }
}

extension ElevenLabs.AgentToolRequestStreamedEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentToolRequestStreamedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentToolRequest = "agent_tool_request"
    }
}
