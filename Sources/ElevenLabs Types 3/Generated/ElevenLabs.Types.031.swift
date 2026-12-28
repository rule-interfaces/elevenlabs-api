import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneNumberSIPTrunkResponseModel: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var label: String
        public var phoneNumberId: String
        @Absent(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.Provider.sipTrunk)
        public let provider: ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.Provider
        public var livekitStack: ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.LivekitStack
        public var supportsInbound: Bool?
        public var supportsOutbound: Bool?
        public var assignedAgent: ElevenLabs.PhoneNumberAgentInfo?
        public var providerConfig: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel?
        public var outboundTrunk: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel?
        public var inboundTrunk: ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel?
        public var storeSipMessages: Bool?

        public init(
            phoneNumber: String,
            label: String,
            phoneNumberId: String,
            livekitStack: ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.LivekitStack,
            supportsInbound: Bool? = nil,
            supportsOutbound: Bool? = nil,
            assignedAgent: ElevenLabs.PhoneNumberAgentInfo? = nil,
            providerConfig: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel? = nil,
            outboundTrunk: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel? = nil,
            inboundTrunk: ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel? = nil,
            storeSipMessages: Bool? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.phoneNumberId = phoneNumberId
            self.livekitStack = livekitStack
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.assignedAgent = assignedAgent
            self.providerConfig = providerConfig
            self.outboundTrunk = outboundTrunk
            self.inboundTrunk = inboundTrunk
            self.storeSipMessages = storeSipMessages
            self.provider = .sipTrunk
        }

        private init(
            phoneNumber: String,
            label: String,
            phoneNumberId: String,
            provider: ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.Provider,
            livekitStack: ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.LivekitStack,
            supportsInbound: Bool?,
            supportsOutbound: Bool?,
            assignedAgent: ElevenLabs.PhoneNumberAgentInfo?,
            providerConfig: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel?,
            outboundTrunk: ElevenLabs.GetPhoneNumberOutboundSIPTrunkConfigResponseModel?,
            inboundTrunk: ElevenLabs.GetPhoneNumberInboundSIPTrunkConfigResponseModel?,
            storeSipMessages: Bool?
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.phoneNumberId = phoneNumberId
            self.provider = provider
            self.livekitStack = livekitStack
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.assignedAgent = assignedAgent
            self.providerConfig = providerConfig
            self.outboundTrunk = outboundTrunk
            self.inboundTrunk = inboundTrunk
            self.storeSipMessages = storeSipMessages
        }
    }
}

extension ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.LivekitStack {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetPhoneNumberSIPTrunkResponseModel {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipTrunk = "sip_trunk"
    }
}

extension ElevenLabs.GetPhoneNumberSIPTrunkResponseModel {
    public enum LivekitStack: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case `static`
        case other(String)
    }
}
