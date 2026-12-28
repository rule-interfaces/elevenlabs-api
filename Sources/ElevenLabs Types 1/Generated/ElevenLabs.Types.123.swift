public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneNumberOutboundSIPTrunkConfigResponseModel: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var transport: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.Transport
        public var mediaEncryption: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.MediaEncryption
        public var hasAuthCredentials: Bool
        public var headers: [String: String]?
        public var attributesToHeaders: [String: String]?
        public var username: String?
        public var hasOutboundTrunk: Bool?
        public var enabledCodecs: [ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.EnabledCodecs]?

        public init(
            address: String,
            transport: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.Transport,
            mediaEncryption: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.MediaEncryption,
            hasAuthCredentials: Bool,
            headers: [String: String]? = nil,
            attributesToHeaders: [String: String]? = nil,
            username: String? = nil,
            hasOutboundTrunk: Bool? = nil,
            enabledCodecs: [ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.EnabledCodecs]? = nil
        ) {
            self.address = address
            self.transport = transport
            self.mediaEncryption = mediaEncryption
            self.hasAuthCredentials = hasAuthCredentials
            self.headers = headers
            self.attributesToHeaders = attributesToHeaders
            self.username = username
            self.hasOutboundTrunk = hasOutboundTrunk
            self.enabledCodecs = enabledCodecs
        }
    }
}

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.Transport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "udp": .udp
            case "tcp": .tcp
            case "tls": .tls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .udp: "udp"
        case .tcp: "tcp"
        case .tls: "tls"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.MediaEncryption {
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

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel.EnabledCodecs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "G722/8000": .g7228000
            case "PCMU/8000": .pcmu8000
            case "PCMA/8000": .pcma8000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .g7228000: "G722/8000"
        case .pcmu8000: "PCMU/8000"
        case .pcma8000: "PCMA/8000"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel {
    public enum Transport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case udp
        case tcp
        case tls
        case other(String)
    }
}

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel {
    public enum MediaEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case allowed
        case required
        case other(String)
    }
}

extension ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel {
    public enum EnabledCodecs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case g7228000
        case pcmu8000
        case pcma8000
        case other(String)
    }
}
