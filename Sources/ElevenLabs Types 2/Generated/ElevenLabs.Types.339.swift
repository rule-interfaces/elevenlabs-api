import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipUriDestinationInput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        @Absent(ElevenLabs.SipUriDestinationInput.TypeValue.sipUri)
        public let type: ElevenLabs.SipUriDestinationInput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .sipUri
        }

        private init(destination: String, type: ElevenLabs.SipUriDestinationInput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.SipUriDestinationInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SipUriDestinationInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUri = "sip_uri"
    }
}
