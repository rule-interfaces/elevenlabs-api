import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneNumberTwilioResponseModel: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var label: String
        public var phoneNumberId: String
        @Absent(ElevenLabs.GetPhoneNumberTwilioResponseModel.Provider.twilio)
        public let provider: ElevenLabs.GetPhoneNumberTwilioResponseModel.Provider
        public var supportsInbound: Bool?
        public var supportsOutbound: Bool?
        public var assignedAgent: ElevenLabs.PhoneNumberAgentInfo?

        public init(phoneNumber: String, label: String, phoneNumberId: String, supportsInbound: Bool? = nil, supportsOutbound: Bool? = nil, assignedAgent: ElevenLabs.PhoneNumberAgentInfo? = nil) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.phoneNumberId = phoneNumberId
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.assignedAgent = assignedAgent
            self.provider = .twilio
        }

        private init(
            phoneNumber: String,
            label: String,
            phoneNumberId: String,
            provider: ElevenLabs.GetPhoneNumberTwilioResponseModel.Provider,
            supportsInbound: Bool?,
            supportsOutbound: Bool?,
            assignedAgent: ElevenLabs.PhoneNumberAgentInfo?
        ) {
            self.phoneNumber = phoneNumber
            self.label = label
            self.phoneNumberId = phoneNumberId
            self.provider = provider
            self.supportsInbound = supportsInbound
            self.supportsOutbound = supportsOutbound
            self.assignedAgent = assignedAgent
        }
    }
}

extension ElevenLabs.GetPhoneNumberTwilioResponseModel.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.GetPhoneNumberTwilioResponseModel {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilio
    }
}
