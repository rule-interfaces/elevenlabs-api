public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneNumberInboundSIPTrunkConfigResponseModel: Hashable, Sendable, JSON.Coded {
        public var allowedAddresses: [String]
        public var mediaEncryption: ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel.MediaEncryption
        public var hasAuthCredentials: Bool
        public var allowedNumbers: [String]?
        public var username: String?
        public var remoteDomains: [String]?
        public var attributesToHeaders: [String: String]?

        public init(
            allowedAddresses: [String],
            mediaEncryption: ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel.MediaEncryption,
            hasAuthCredentials: Bool,
            allowedNumbers: [String]? = nil,
            username: String? = nil,
            remoteDomains: [String]? = nil,
            attributesToHeaders: [String: String]? = nil
        ) {
            self.allowedAddresses = allowedAddresses
            self.mediaEncryption = mediaEncryption
            self.hasAuthCredentials = hasAuthCredentials
            self.allowedNumbers = allowedNumbers
            self.username = username
            self.remoteDomains = remoteDomains
            self.attributesToHeaders = attributesToHeaders
        }
    }
}

extension ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel.MediaEncryption {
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

extension ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel {
    public enum MediaEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case allowed
        case required
        case other(String)
    }
}
