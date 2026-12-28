public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipUriDynamicVariableDestinationOutput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public let type: ElevenLabs.SipUriDynamicVariableDestinationOutput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .sipUriDynamicVariable
        }

        private init(destination: String, type: ElevenLabs.SipUriDynamicVariableDestinationOutput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.SipUriDynamicVariableDestinationOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SipUriDynamicVariableDestinationOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUriDynamicVariable = "sip_uri_dynamic_variable"
    }
}
