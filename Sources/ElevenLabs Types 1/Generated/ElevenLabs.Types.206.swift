import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberDynamicVariableTransferDestination: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PhoneNumberDynamicVariableTransferDestination.TypeValue.phoneDynamicVariable)
        public let type: ElevenLabs.PhoneNumberDynamicVariableTransferDestination.TypeValue
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
            self.type = .phoneDynamicVariable
        }

        private init(type: ElevenLabs.PhoneNumberDynamicVariableTransferDestination.TypeValue, phoneNumber: String) {
            self.type = type
            self.phoneNumber = phoneNumber
        }
    }
}

extension ElevenLabs.PhoneNumberDynamicVariableTransferDestination.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneNumberDynamicVariableTransferDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneDynamicVariable = "phone_dynamic_variable"
    }
}
