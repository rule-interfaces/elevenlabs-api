import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTwilioPhoneNumberRequest: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var label: String
        @Absent(ElevenLabs.CreateTwilioPhoneNumberRequest.Provider.twilio)
        public let provider: ElevenLabs.CreateTwilioPhoneNumberRequest.Provider
        public var sid: String
        public var token: String
        public var supportsInbound: Bool?
        public var supportsOutbound: Bool?
        public var agentId: String?
        public var accountAuthToken: String?
        public var regionConfig: ElevenLabs.RegionConfigRequest?
        public var enableSms: Bool?

        public init(
            phoneNumber: String,
            label: String,
            sid: String,
            token: String,
            supportsInbound: Bool? = nil,
            supportsOutbound: Bool? = nil,
            agentId: String? = nil,
            accountAuthToken: String? = nil,
            regionConfig: ElevenLabs.RegionConfigRequest? = nil,
            enableSms: Bool? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.sid = sid
            self.token = token
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.accountAuthToken = accountAuthToken
            self.regionConfig = regionConfig
            self.enableSms = enableSms
            self.provider = .twilio
        }

        private init(
            phoneNumber: String,
            label: String,
            provider: ElevenLabs.CreateTwilioPhoneNumberRequest.Provider,
            sid: String,
            token: String,
            supportsInbound: Bool?,
            supportsOutbound: Bool?,
            agentId: String?,
            accountAuthToken: String?,
            regionConfig: ElevenLabs.RegionConfigRequest?,
            enableSms: Bool?
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.provider = provider
            self.sid = sid
            self.token = token
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.accountAuthToken = accountAuthToken
            self.regionConfig = regionConfig
            self.enableSms = enableSms
        }
    }
}

extension ElevenLabs.CreateTwilioPhoneNumberRequest.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateTwilioPhoneNumberRequest {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilio
    }
}
