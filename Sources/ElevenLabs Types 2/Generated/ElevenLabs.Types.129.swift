import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResponseStreamedEvent: Hashable, Sendable, JSON.Coded {
        public var agentToolResponse: ElevenLabs.AgentToolResponseClientEventData
        @Absent(ElevenLabs.AgentToolResponseStreamedEvent.TypeValue.agentToolResponse)
        public let type: ElevenLabs.AgentToolResponseStreamedEvent.TypeValue

        public init(agentToolResponse: ElevenLabs.AgentToolResponseClientEventData) {
            self.agentToolResponse = agentToolResponse
            self.type = .agentToolResponse
        }

        private init(agentToolResponse: ElevenLabs.AgentToolResponseClientEventData, type: ElevenLabs.AgentToolResponseStreamedEvent.TypeValue) {
            self.agentToolResponse = agentToolResponse
            self.type = type
        }
    }
}

extension ElevenLabs.AgentToolResponseStreamedEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentToolResponseStreamedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentToolResponse = "agent_tool_response"
    }
}
