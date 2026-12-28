import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneChannelConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PhoneChannelConfigInput.Channel.phone)
        public let channel: ElevenLabs.PhoneChannelConfigInput.Channel
        public var agentPhoneNumberId: String
        public var modeConfig: ElevenLabs.PhoneVoiceConfigInput?

        public init(agentPhoneNumberId: String, modeConfig: ElevenLabs.PhoneVoiceConfigInput? = nil) {
            self.agentPhoneNumberId = agentPhoneNumberId
            self.modeConfig = modeConfig
            self.channel = .phone
        }

        private init(channel: ElevenLabs.PhoneChannelConfigInput.Channel, agentPhoneNumberId: String, modeConfig: ElevenLabs.PhoneVoiceConfigInput?) {
            self.channel = channel
            self.agentPhoneNumberId = agentPhoneNumberId
            self.modeConfig = modeConfig
        }
    }
}

extension ElevenLabs.PhoneChannelConfigInput.Channel {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneChannelConfigInput {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
