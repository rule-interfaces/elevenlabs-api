public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketSubscriberResponse: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.TicketSubscriberResponse.TypeValue
        public var id: String
        public var name: String?
        public var email: String?

        public init(id: String, name: String? = nil, email: String? = nil) {
            self.id = id
            self.name = name
            self.email = email
            self.type = .humanAgent
        }

        private init(type: ElevenLabs.TicketSubscriberResponse.TypeValue, id: String, name: String?, email: String?) {
            self.type = type
            self.id = id
            self.name = name
            self.email = email
        }
    }
}

extension ElevenLabs.TicketSubscriberResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketSubscriberResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case humanAgent = "human_agent"
    }
}
