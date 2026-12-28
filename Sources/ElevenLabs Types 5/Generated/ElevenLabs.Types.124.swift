import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneChannelConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PhoneChannelConfigOutput.Channel.phone)
        public let channel: ElevenLabs.PhoneChannelConfigOutput.Channel
        public var agentPhoneNumberId: String
        public var modeConfig: ElevenLabs.PhoneVoiceConfigOutput?

        public init(agentPhoneNumberId: String, modeConfig: ElevenLabs.PhoneVoiceConfigOutput? = nil) {
            self.agentPhoneNumberId = agentPhoneNumberId
            self.modeConfig = modeConfig
            self.channel = .phone
        }

        private init(channel: ElevenLabs.PhoneChannelConfigOutput.Channel, agentPhoneNumberId: String, modeConfig: ElevenLabs.PhoneVoiceConfigOutput?) {
            self.channel = channel
            self.agentPhoneNumberId = agentPhoneNumberId
            self.modeConfig = modeConfig
        }
    }
}

extension ElevenLabs.PhoneChannelConfigOutput.Channel {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneChannelConfigOutput {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
