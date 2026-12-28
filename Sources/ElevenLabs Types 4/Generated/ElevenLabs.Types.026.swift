import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSIPTrunkPhoneNumberRequestV2: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var label: String
        @Absent(ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.Provider.sipTrunk)
        public let provider: ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.Provider
        public var supportsInbound: Bool?
        public var supportsOutbound: Bool?
        public var agentId: String?
        public var inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel?
        public var outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel?

        public init(
            phoneNumber: String,
            label: String,
            supportsInbound: Bool? = nil,
            supportsOutbound: Bool? = nil,
            agentId: String? = nil,
            inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel? = nil,
            outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.inboundTrunkConfig = inboundTrunkConfig
            self.outboundTrunkConfig = outboundTrunkConfig
            self.provider = .sipTrunk
        }

        private init(
            phoneNumber: String,
            label: String,
            provider: ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.Provider,
            supportsInbound: Bool?,
            supportsOutbound: Bool?,
            agentId: String?,
            inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel?,
            outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel?
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.provider = provider
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.inboundTrunkConfig = inboundTrunkConfig
            self.outboundTrunkConfig = outboundTrunkConfig
        }
    }
}

extension ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2 {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipTrunk = "sip_trunk"
    }
}
