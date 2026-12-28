import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketHumanAgentAssigneeRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketHumanAgentAssigneeRequest.TypeValue.humanAgent)
        public let type: ElevenLabs.TicketHumanAgentAssigneeRequest.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .humanAgent
        }

        private init(type: ElevenLabs.TicketHumanAgentAssigneeRequest.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension ElevenLabs.TicketHumanAgentAssigneeRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketHumanAgentAssigneeRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case humanAgent = "human_agent"
    }
}
