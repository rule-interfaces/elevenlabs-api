import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppChannelConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppChannelConfig.Channel.whatsapp)
        public let channel: ElevenLabs.WhatsAppChannelConfig.Channel
        public var whatsappPhoneNumberId: String
        public var modeConfig: ElevenLabs.WhatsAppChannelConfig.ModeConfig

        public init(whatsappPhoneNumberId: String, modeConfig: ElevenLabs.WhatsAppChannelConfig.ModeConfig) {
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.modeConfig = modeConfig
            self.channel = .whatsapp
        }

        private init(channel: ElevenLabs.WhatsAppChannelConfig.Channel, whatsappPhoneNumberId: String, modeConfig: ElevenLabs.WhatsAppChannelConfig.ModeConfig) {
            self.channel = channel
            self.whatsappPhoneNumberId = whatsappPhoneNumberId
            self.modeConfig = modeConfig
        }
    }
}

extension ElevenLabs.WhatsAppChannelConfig.Channel {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppChannelConfig.ModeConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("voice") { return .whatsAppVoiceConfig(try ElevenLabs.WhatsAppVoiceConfig.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("message") { return .whatsAppMessageConfig(try ElevenLabs.WhatsAppMessageConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .whatsAppVoiceConfig(let value): try ElevenLabs.WhatsAppVoiceConfig.coder.json(value)
                case .whatsAppMessageConfig(let value): try ElevenLabs.WhatsAppMessageConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WhatsAppChannelConfig {
    public enum Channel: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsapp
    }
}

extension ElevenLabs.WhatsAppChannelConfig {
    public enum ModeConfig: Hashable, Sendable, JSON.Coded {
        indirect case whatsAppVoiceConfig(ElevenLabs.WhatsAppVoiceConfig)
        indirect case whatsAppMessageConfig(ElevenLabs.WhatsAppMessageConfig)
        case other(JSON)
    }
}
