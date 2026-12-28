import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPUriTransferDestination: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SIPUriTransferDestination.TypeValue.sipUri)
        public let type: ElevenLabs.SIPUriTransferDestination.TypeValue
        public var sipUri: String

        public init(sipUri: String) {
            self.sipUri = sipUri
            self.type = .sipUri
        }

        private init(type: ElevenLabs.SIPUriTransferDestination.TypeValue, sipUri: String) {
            self.type = type
            self.sipUri = sipUri
        }
    }
}

extension ElevenLabs.SIPUriTransferDestination.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPUriTransferDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUri = "sip_uri"
    }
}
