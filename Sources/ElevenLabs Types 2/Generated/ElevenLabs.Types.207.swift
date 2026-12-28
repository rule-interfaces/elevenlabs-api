import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPUriDynamicVariableTransferDestination: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SIPUriDynamicVariableTransferDestination.TypeValue.sipUriDynamicVariable)
        public let type: ElevenLabs.SIPUriDynamicVariableTransferDestination.TypeValue
        public var sipUri: String

        public init(sipUri: String) {
            self.sipUri = sipUri
            self.type = .sipUriDynamicVariable
        }

        private init(type: ElevenLabs.SIPUriDynamicVariableTransferDestination.TypeValue, sipUri: String) {
            self.type = type
            self.sipUri = sipUri
        }
    }
}

extension ElevenLabs.SIPUriDynamicVariableTransferDestination.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPUriDynamicVariableTransferDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUriDynamicVariable = "sip_uri_dynamic_variable"
    }
}
