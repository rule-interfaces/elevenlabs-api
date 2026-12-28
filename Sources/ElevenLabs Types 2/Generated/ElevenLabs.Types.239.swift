public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketEventAIAgentAuthorResponse: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.TicketEventAIAgentAuthorResponse.TypeValue
        public var id: String
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
            self.type = .aiAgent
        }

        private init(type: ElevenLabs.TicketEventAIAgentAuthorResponse.TypeValue, id: String, name: String?) {
            self.type = type
            self.id = id
            self.name = name
        }
    }
}

extension ElevenLabs.TicketEventAIAgentAuthorResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketEventAIAgentAuthorResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgent = "ai_agent"
    }
}
