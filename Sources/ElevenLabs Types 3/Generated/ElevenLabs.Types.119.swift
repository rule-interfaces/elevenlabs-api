public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TTSConversationalConfigOverride: Hashable, Sendable, JSON.Coded {
        public var modelId: ElevenLabs.TTSConversationalConfigOverride.ModelId?
        public var voiceId: String?
        public var supportedVoices: [ElevenLabs.SupportedVoice]?
        public var stability: Double?
        public var speed: Double?
        public var similarityBoost: Double?
        public var cloneStrength: Double?
        public var gainDb: Double?
        public var pronunciationDictionaryLocators: [ElevenLabs.PydanticPronunciationDictionaryVersionLocator]?

        public init(
            modelId: ElevenLabs.TTSConversationalConfigOverride.ModelId? = nil,
            voiceId: String? = nil,
            supportedVoices: [ElevenLabs.SupportedVoice]? = nil,
            stability: Double? = nil,
            speed: Double? = nil,
            similarityBoost: Double? = nil,
            cloneStrength: Double? = nil,
            gainDb: Double? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PydanticPronunciationDictionaryVersionLocator]? = nil
        ) {
            self.modelId = modelId
            self.voiceId = voiceId
            self.supportedVoices = supportedVoices
            self.stability = stability
            self.speed = speed
            self.similarityBoost = similarityBoost
            self.cloneStrength = cloneStrength
            self.gainDb = gainDb
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
        }
    }
}

extension ElevenLabs.TTSConversationalConfigOverride.ModelId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eleven_turbo_v2": .elevenTurboV2
            case "eleven_turbo_v2_5": .elevenTurboV25
            case "eleven_flash_v2": .elevenFlashV2
            case "eleven_flash_v2_5": .elevenFlashV25
            case "eleven_multilingual_v2": .elevenMultilingualV2
            case "eleven_v3_conversational": .elevenV3Conversational
            case "eleven_v4": .elevenV4
            case "eleven_v4_turbo": .elevenV4Turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevenTurboV2: "eleven_turbo_v2"
        case .elevenTurboV25: "eleven_turbo_v2_5"
        case .elevenFlashV2: "eleven_flash_v2"
        case .elevenFlashV25: "eleven_flash_v2_5"
        case .elevenMultilingualV2: "eleven_multilingual_v2"
        case .elevenV3Conversational: "eleven_v3_conversational"
        case .elevenV4: "eleven_v4"
        case .elevenV4Turbo: "eleven_v4_turbo"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TTSConversationalConfigOverride {
    public enum ModelId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenTurboV2
        case elevenTurboV25
        case elevenFlashV2
        case elevenFlashV25
        case elevenMultilingualV2
        case elevenV3Conversational
        case elevenV4
        case elevenV4Turbo
        case other(String)
    }
}
