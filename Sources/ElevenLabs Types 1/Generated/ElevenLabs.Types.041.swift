import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExotelPhoneNumberRequest: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var label: String
        @Absent(ElevenLabs.CreateExotelPhoneNumberRequest.Provider.exotel)
        public let provider: ElevenLabs.CreateExotelPhoneNumberRequest.Provider
        public var accountSid: String
        public var apiKey: String
        public var apiToken: String
        public var apiSubdomain: ElevenLabs.CreateExotelPhoneNumberRequest.ApiSubdomain
        public var appId: String
        public var supportsInbound: Bool?
        public var supportsOutbound: Bool?
        public var agentId: String?
        public var appletUrl: String?

        public init(
            phoneNumber: String,
            label: String,
            accountSid: String,
            apiKey: String,
            apiToken: String,
            apiSubdomain: ElevenLabs.CreateExotelPhoneNumberRequest.ApiSubdomain,
            appId: String,
            supportsInbound: Bool? = nil,
            supportsOutbound: Bool? = nil,
            agentId: String? = nil,
            appletUrl: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.accountSid = accountSid
            self.apiKey = apiKey
            self.apiToken = apiToken
            self.apiSubdomain = apiSubdomain
            self.appId = appId
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.appletUrl = appletUrl
            self.provider = .exotel
        }

        private init(
            phoneNumber: String,
            label: String,
            provider: ElevenLabs.CreateExotelPhoneNumberRequest.Provider,
            accountSid: String,
            apiKey: String,
            apiToken: String,
            apiSubdomain: ElevenLabs.CreateExotelPhoneNumberRequest.ApiSubdomain,
            appId: String,
            supportsInbound: Bool?,
            supportsOutbound: Bool?,
            agentId: String?,
            appletUrl: String?
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.provider = provider
            self.accountSid = accountSid
            self.apiKey = apiKey
            self.apiToken = apiToken
            self.apiSubdomain = apiSubdomain
            self.appId = appId
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.appletUrl = appletUrl
        }
    }
}

extension ElevenLabs.CreateExotelPhoneNumberRequest.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateExotelPhoneNumberRequest.ApiSubdomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api.in.exotel.com": .apiInExotelCom
            case "api.exotel.com": .apiExotelCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiInExotelCom: "api.in.exotel.com"
        case .apiExotelCom: "api.exotel.com"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CreateExotelPhoneNumberRequest {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotel
    }
}

extension ElevenLabs.CreateExotelPhoneNumberRequest {
    public enum ApiSubdomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiInExotelCom
        case apiExotelCom
        case other(String)
    }
}
