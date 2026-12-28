import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentChatResponsePartClientEvent: Hashable, Sendable, JSON.Coded {
        public var textResponsePart: ElevenLabs.AgentChatResponsePartClientEventData
        @Absent(ElevenLabs.AgentChatResponsePartClientEvent.TypeValue.agentChatResponsePart)
        public let type: ElevenLabs.AgentChatResponsePartClientEvent.TypeValue

        public init(textResponsePart: ElevenLabs.AgentChatResponsePartClientEventData) {
            self.textResponsePart = textResponsePart
            self.type = .agentChatResponsePart
        }

        private init(textResponsePart: ElevenLabs.AgentChatResponsePartClientEventData, type: ElevenLabs.AgentChatResponsePartClientEvent.TypeValue) {
            self.textResponsePart = textResponsePart
            self.type = type
        }
    }
}

extension ElevenLabs.AgentChatResponsePartClientEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentChatResponsePartClientEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentChatResponsePart = "agent_chat_response_part"
    }
}
