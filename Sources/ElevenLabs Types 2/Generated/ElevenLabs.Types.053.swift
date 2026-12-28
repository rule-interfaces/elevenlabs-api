import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketRequesterByEmailRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketRequesterByEmailRequest.TypeValue.email)
        public let type: ElevenLabs.TicketRequesterByEmailRequest.TypeValue
        public var value: String
        public var fullName: String?

        public init(value: String, fullName: String? = nil) {
            self.value = value
            self.fullName = fullName
            self.type = .email
        }

        private init(type: ElevenLabs.TicketRequesterByEmailRequest.TypeValue, value: String, fullName: String?) {
            self.type = type
            self.value = value
            self.fullName = fullName
        }
    }
}

extension ElevenLabs.TicketRequesterByEmailRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketRequesterByEmailRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
