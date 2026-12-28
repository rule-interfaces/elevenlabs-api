public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TTSConversationalConfigWorkflowOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var modelId: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.ModelId?
        public var voiceId: String?
        public var supportedVoices: [ElevenLabs.SupportedVoice]?
        public var expressiveMode: Bool?
        public var suggestedAudioTags: [ElevenLabs.SuggestedAudioTag]?
        public var agentOutputAudioFormat: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.AgentOutputAudioFormat?
        public var optimizeStreamingLatency: Int64?
        public var stability: Double?
        public var speed: Double?
        public var similarityBoost: Double?
        public var cloneStrength: Double?
        public var gainDb: Double?
        public var textNormalisationType: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.TextNormalisationType?
        public var pronunciationDictionaryLocators: [ElevenLabs.PydanticPronunciationDictionaryVersionLocator]?
        public var enablePhonemeTags: Bool?
        public var audioEffects: ElevenLabs.EffectsSpecOutput?

        public init(
            modelId: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.ModelId? = nil,
            voiceId: String? = nil,
            supportedVoices: [ElevenLabs.SupportedVoice]? = nil,
            expressiveMode: Bool? = nil,
            suggestedAudioTags: [ElevenLabs.SuggestedAudioTag]? = nil,
            agentOutputAudioFormat: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.AgentOutputAudioFormat? = nil,
            optimizeStreamingLatency: Int64? = nil,
            stability: Double? = nil,
            speed: Double? = nil,
            similarityBoost: Double? = nil,
            cloneStrength: Double? = nil,
            gainDb: Double? = nil,
            textNormalisationType: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.TextNormalisationType? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PydanticPronunciationDictionaryVersionLocator]? = nil,
            enablePhonemeTags: Bool? = nil,
            audioEffects: ElevenLabs.EffectsSpecOutput? = nil
        ) {
            self.modelId = modelId
            self.voiceId = voiceId
            self.supportedVoices = supportedVoices
            self.expressiveMode = expressiveMode
            self.suggestedAudioTags = suggestedAudioTags
            self.agentOutputAudioFormat = agentOutputAudioFormat
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.stability = stability
            self.speed = speed
            self.similarityBoost = similarityBoost
            self.cloneStrength = cloneStrength
            self.gainDb = gainDb
            self.textNormalisationType = textNormalisationType
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.enablePhonemeTags = enablePhonemeTags
            self.audioEffects = audioEffects
        }
    }
}

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.ModelId {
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

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.AgentOutputAudioFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pcm_8000": .pcm8000
            case "pcm_16000": .pcm16000
            case "pcm_22050": .pcm22050
            case "pcm_24000": .pcm24000
            case "pcm_44100": .pcm44100
            case "pcm_48000": .pcm48000
            case "ulaw_8000": .ulaw8000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pcm8000: "pcm_8000"
        case .pcm16000: "pcm_16000"
        case .pcm22050: "pcm_22050"
        case .pcm24000: "pcm_24000"
        case .pcm44100: "pcm_44100"
        case .pcm48000: "pcm_48000"
        case .ulaw8000: "ulaw_8000"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput.TextNormalisationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system_prompt": .systemPrompt
            case "elevenlabs": .elevenlabs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .systemPrompt: "system_prompt"
        case .elevenlabs: "elevenlabs"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput {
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

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput {
    public enum AgentOutputAudioFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pcm8000
        case pcm16000
        case pcm22050
        case pcm24000
        case pcm44100
        case pcm48000
        case ulaw8000
        case other(String)
    }
}

extension ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput {
    public enum TextNormalisationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case systemPrompt
        case elevenlabs
        case other(String)
    }
}
