import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneDynamicVariableDestinationInput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        @Absent(ElevenLabs.PhoneDynamicVariableDestinationInput.TypeValue.phoneDynamicVariable)
        public let type: ElevenLabs.PhoneDynamicVariableDestinationInput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .phoneDynamicVariable
        }

        private init(destination: String, type: ElevenLabs.PhoneDynamicVariableDestinationInput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.PhoneDynamicVariableDestinationInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneDynamicVariableDestinationInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneDynamicVariable = "phone_dynamic_variable"
    }
}
