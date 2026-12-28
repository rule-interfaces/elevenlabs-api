import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseClientEvent: Hashable, Sendable, JSON.Coded {
        public var agentResponseEvent: ElevenLabs.AgentResponseClientEventData
        @Absent(ElevenLabs.AgentResponseClientEvent.TypeValue.agentResponse)
        public let type: ElevenLabs.AgentResponseClientEvent.TypeValue

        public init(agentResponseEvent: ElevenLabs.AgentResponseClientEventData) {
            self.agentResponseEvent = agentResponseEvent
            self.type = .agentResponse
        }

        private init(agentResponseEvent: ElevenLabs.AgentResponseClientEventData, type: ElevenLabs.AgentResponseClientEvent.TypeValue) {
            self.agentResponseEvent = agentResponseEvent
            self.type = type
        }
    }
}

extension ElevenLabs.AgentResponseClientEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentResponseClientEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentResponse = "agent_response"
    }
}
