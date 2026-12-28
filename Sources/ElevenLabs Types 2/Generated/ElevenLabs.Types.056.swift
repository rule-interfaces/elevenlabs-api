import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketHumanAgentAuthorRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketHumanAgentAuthorRequest.TypeValue.humanAgent)
        public let type: ElevenLabs.TicketHumanAgentAuthorRequest.TypeValue

        public init() {
            self.type = .humanAgent
        }

        private init(type: ElevenLabs.TicketHumanAgentAuthorRequest.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.TicketHumanAgentAuthorRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketHumanAgentAuthorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case humanAgent = "human_agent"
    }
}
