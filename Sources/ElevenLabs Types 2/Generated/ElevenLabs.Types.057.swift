import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketAIAgentAssigneeRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketAIAgentAssigneeRequest.TypeValue.aiAgent)
        public let type: ElevenLabs.TicketAIAgentAssigneeRequest.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .aiAgent
        }

        private init(type: ElevenLabs.TicketAIAgentAssigneeRequest.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension ElevenLabs.TicketAIAgentAssigneeRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketAIAgentAssigneeRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgent = "ai_agent"
    }
}
