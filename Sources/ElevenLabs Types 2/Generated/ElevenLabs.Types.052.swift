import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketRequesterByUserIdRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketRequesterByUserIdRequest.TypeValue.userId)
        public let type: ElevenLabs.TicketRequesterByUserIdRequest.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .userId
        }

        private init(type: ElevenLabs.TicketRequesterByUserIdRequest.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.TicketRequesterByUserIdRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketRequesterByUserIdRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userId = "user_id"
    }
}
