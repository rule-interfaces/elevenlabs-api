import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitWhatsAppChannelConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SubmitWhatsAppChannelConfig.Channel.whatsapp)
        public let channel: ElevenLabs.SubmitWhatsAppChannelConfig.Channel
        public var whatsappPhoneNumberId: String
        public var modeConfig: ElevenLabs.SubmitWhatsAppChannelConfig.ModeConfig

        public init(whatsappPhoneNumberId: String, modeConfig: ElevenLabs.SubmitWhatsAppChannelConfig.ModeConfig) {
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.modeConfig = modeConfig
            self.channel = .whatsapp
        }

        private init(channel: ElevenLabs.SubmitWhatsAppChannelConfig.Channel, whatsappPhoneNumberId: String, modeConfig: ElevenLabs.SubmitWhatsAppChannelConfig.ModeConfig) {
            self.channel = channel
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.modeConfig = modeConfig
        }
    }
}

extension ElevenLabs.SubmitWhatsAppChannelConfig.Channel {
    public var description: String { rawValue }
}

extension ElevenLabs.SubmitWhatsAppChannelConfig.ModeConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("voice") { return .whatsAppVoiceConfig(try ElevenLabs.WhatsAppVoiceConfig.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("message") { return .submitWhatsAppMessageConfig(try ElevenLabs.SubmitWhatsAppMessageConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .whatsAppVoiceConfig(let value): try ElevenLabs.WhatsAppVoiceConfig.coder.json(value)
                case .submitWhatsAppMessageConfig(let value): try ElevenLabs.SubmitWhatsAppMessageConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SubmitWhatsAppChannelConfig {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsapp
    }
}

extension ElevenLabs.SubmitWhatsAppChannelConfig {
    public enum ModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case whatsAppVoiceConfig(ElevenLabs.WhatsAppVoiceConfig)
        indirect case submitWhatsAppMessageConfig(ElevenLabs.SubmitWhatsAppMessageConfig)
        case other(JSON)
    }
}
