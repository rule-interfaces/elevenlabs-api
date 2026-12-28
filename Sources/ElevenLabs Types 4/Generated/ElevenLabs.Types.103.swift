public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElevenFlashV25Request: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var voice: String
        public let modelId: ElevenLabs.ElevenFlashV25Request.ModelId
        public var webhook: ElevenLabs.WebhookTarget?
        public var outputFormat: ElevenLabs.ElevenFlashV25Request.OutputFormat?
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocator]?
        public var languageCode: String?
        public var voiceSettings: ElevenLabs.ElevenFlashV25VoiceSettings?

        public init(
            text: String,
            voice: String,
            webhook: ElevenLabs.WebhookTarget? = nil,
            outputFormat: ElevenLabs.ElevenFlashV25Request.OutputFormat? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocator]? = nil,
            languageCode: String? = nil,
            voiceSettings: ElevenLabs.ElevenFlashV25VoiceSettings? = nil
        ) {
            self.text = text
            self.voice = voice
            self.webhook = webhook
            self.outputFormat = outputFormat
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.languageCode = languageCode
            self.voiceSettings = voiceSettings
            self.modelId = .elevenFlashV25
        }

        private init(
            text: String,
            voice: String,
            modelId: ElevenLabs.ElevenFlashV25Request.ModelId,
            webhook: ElevenLabs.WebhookTarget?,
            outputFormat: ElevenLabs.ElevenFlashV25Request.OutputFormat?,
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocator]?,
            languageCode: String?,
            voiceSettings: ElevenLabs.ElevenFlashV25VoiceSettings?
        ) {
            self.text = text
            self.voice = voice
            self.modelId = modelId
            self.webhook = webhook
            self.outputFormat = outputFormat
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.languageCode = languageCode
            self.voiceSettings = voiceSettings
        }
    }
}

extension ElevenLabs.ElevenFlashV25Request.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3_22050_32": .mp32205032
            case "mp3_24000_48": .mp32400048
            case "mp3_44100_32": .mp34410032
            case "mp3_44100_64": .mp34410064
            case "mp3_44100_96": .mp34410096
            case "mp3_44100_128": .mp344100128
            case "mp3_44100_192": .mp344100192
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp32205032: "mp3_22050_32"
        case .mp32400048: "mp3_24000_48"
        case .mp34410032: "mp3_44100_32"
        case .mp34410064: "mp3_44100_64"
        case .mp34410096: "mp3_44100_96"
        case .mp344100128: "mp3_44100_128"
        case .mp344100192: "mp3_44100_192"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ElevenFlashV25Request.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabs.ElevenFlashV25Request {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp32205032
        case mp32400048
        case mp34410032
        case mp34410064
        case mp34410096
        case mp344100128
        case mp344100192
        case other(String)
    }
}

extension ElevenLabs.ElevenFlashV25Request {
    public enum ModelId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elevenFlashV25 = "eleven_flash_v2_5"
    }
}
