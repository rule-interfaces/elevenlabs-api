public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipUriDestinationOutput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public let type: ElevenLabs.SipUriDestinationOutput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .sipUri
        }

        private init(destination: String, type: ElevenLabs.SipUriDestinationOutput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.SipUriDestinationOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SipUriDestinationOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipUri = "sip_uri"
    }
}
