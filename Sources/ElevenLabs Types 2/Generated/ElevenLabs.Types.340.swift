import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipUriDynamicVariableDestinationInput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        @Absent(ElevenLabs.SipUriDynamicVariableDestinationInput.TypeValue.sipUriDynamicVariable)
        public let type: ElevenLabs.SipUriDynamicVariableDestinationInput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .sipUriDynamicVariable
        }

        private init(destination: String, type: ElevenLabs.SipUriDynamicVariableDestinationInput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.SipUriDynamicVariableDestinationInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SipUriDynamicVariableDestinationInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUriDynamicVariable = "sip_uri_dynamic_variable"
    }
}
