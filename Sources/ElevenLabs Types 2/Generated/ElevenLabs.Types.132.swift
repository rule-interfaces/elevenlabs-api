import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResponseFullPayloadStreamedEvent: Hashable, Sendable, JSON.Coded {
        public var agentToolResponseFullPayload: ElevenLabs.AgentToolResponseFullPayloadClientEventData
        @Absent(ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.TypeValue.agentToolResponseFullPayload)
        public let type: ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.TypeValue

        public init(agentToolResponseFullPayload: ElevenLabs.AgentToolResponseFullPayloadClientEventData) {
            self.agentToolResponseFullPayload = agentToolResponseFullPayload
            self.type = .agentToolResponseFullPayload
        }

        private init(agentToolResponseFullPayload: ElevenLabs.AgentToolResponseFullPayloadClientEventData, type: ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.TypeValue) {
            self.agentToolResponseFullPayload = agentToolResponseFullPayload
            self.type = type
        }
    }
}

extension ElevenLabs.AgentToolResponseFullPayloadStreamedEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentToolResponseFullPayloadStreamedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentToolResponseFullPayload = "agent_tool_response_full_payload"
    }
}
