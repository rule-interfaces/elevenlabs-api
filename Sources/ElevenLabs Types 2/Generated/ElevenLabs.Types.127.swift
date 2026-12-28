import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentReasoningResponsePartClientEvent: Hashable, Sendable, JSON.Coded {
        public var reasoningResponsePart: ElevenLabs.AgentReasoningResponsePartClientEventData
        @Absent(ElevenLabs.AgentReasoningResponsePartClientEvent.TypeValue.agentReasoningResponsePart)
        public let type: ElevenLabs.AgentReasoningResponsePartClientEvent.TypeValue

        public init(reasoningResponsePart: ElevenLabs.AgentReasoningResponsePartClientEventData) {
            self.reasoningResponsePart = reasoningResponsePart
            self.type = .agentReasoningResponsePart
        }

        private init(reasoningResponsePart: ElevenLabs.AgentReasoningResponsePartClientEventData, type: ElevenLabs.AgentReasoningResponsePartClientEvent.TypeValue) {
            self.reasoningResponsePart = reasoningResponsePart
            self.type = type
        }
    }
}

extension ElevenLabs.AgentReasoningResponsePartClientEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentReasoningResponsePartClientEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentReasoningResponsePart = "agent_reasoning_response_part"
    }
}
