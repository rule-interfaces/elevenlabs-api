public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneDynamicVariableDestinationOutput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public let type: ElevenLabs.PhoneDynamicVariableDestinationOutput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .phoneDynamicVariable
        }

        private init(destination: String, type: ElevenLabs.PhoneDynamicVariableDestinationOutput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.PhoneDynamicVariableDestinationOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneDynamicVariableDestinationOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneDynamicVariable = "phone_dynamic_variable"
    }
}
