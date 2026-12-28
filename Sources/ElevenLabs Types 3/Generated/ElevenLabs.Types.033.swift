public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundSIPTrunkConfigRequestModel: Hashable, Sendable, JSON.Coded {
        public var allowedAddresses: [String]?
        public var allowedNumbers: [String]?
        public var mediaEncryption: ElevenLabs.InboundSIPTrunkConfigRequestModel.MediaEncryption?
        public var credentials: ElevenLabs.SIPTrunkCredentialsRequestModel?
        public var remoteDomains: [String]?
        public var attributesToHeaders: [String: String]?

        public init(
            allowedAddresses: [String]? = nil,
            allowedNumbers: [String]? = nil,
            mediaEncryption: ElevenLabs.InboundSIPTrunkConfigRequestModel.MediaEncryption? = nil,
            credentials: ElevenLabs.SIPTrunkCredentialsRequestModel? = nil,
            remoteDomains: [String]? = nil,
            attributesToHeaders: [String: String]? = nil
        ) {
            self.allowedAddresses = allowedAddresses
            self.allowedNumbers = allowedNumbers
            self.mediaEncryption = mediaEncryption
            self.credentials = credentials
            self.remoteDomains = remoteDomains
            self.attributesToHeaders = attributesToHeaders
        }
    }
}

extension ElevenLabs.InboundSIPTrunkConfigRequestModel.MediaEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "allowed": .allowed
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .allowed: "allowed"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InboundSIPTrunkConfigRequestModel {
    public enum MediaEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case allowed
        case required
        case other(String)
    }
}
