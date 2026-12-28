import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketRequesterAuthorRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketRequesterAuthorRequest.TypeValue.requester)
        public let type: ElevenLabs.TicketRequesterAuthorRequest.TypeValue

        public init() {
            self.type = .requester
        }

        private init(type: ElevenLabs.TicketRequesterAuthorRequest.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.TicketRequesterAuthorRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketRequesterAuthorRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requester
    }
}
