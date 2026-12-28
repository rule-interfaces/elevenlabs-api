import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberTransferDestination: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PhoneNumberTransferDestination.TypeValue.phone)
        public let type: ElevenLabs.PhoneNumberTransferDestination.TypeValue
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
            self.type = .phone
        }

        private init(type: ElevenLabs.PhoneNumberTransferDestination.TypeValue, phoneNumber: String) {
            self.type = type
            self.phoneNumber = phoneNumber
        }
    }
}

extension ElevenLabs.PhoneNumberTransferDestination.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneNumberTransferDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
