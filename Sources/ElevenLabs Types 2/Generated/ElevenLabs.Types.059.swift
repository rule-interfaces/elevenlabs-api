import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketSubscriberRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketSubscriberRequest.TypeValue.humanAgent)
        public let type: ElevenLabs.TicketSubscriberRequest.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .humanAgent
        }

        private init(type: ElevenLabs.TicketSubscriberRequest.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension ElevenLabs.TicketSubscriberRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketSubscriberRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case humanAgent = "human_agent"
    }
}
