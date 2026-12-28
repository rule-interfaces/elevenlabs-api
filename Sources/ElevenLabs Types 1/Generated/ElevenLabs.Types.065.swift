import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASRConversationalConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASRConversationalConfig.Quality.high)
        public let quality: ElevenLabs.ASRConversationalConfig.Quality
        public var provider: ElevenLabs.ASRConversationalConfig.Provider?
        public var userInputAudioFormat: ElevenLabs.ASRConversationalConfig.UserInputAudioFormat?
        public var keywords: [String]?

        public init(provider: ElevenLabs.ASRConversationalConfig.Provider? = nil, userInputAudioFormat: ElevenLabs.ASRConversationalConfig.UserInputAudioFormat? = nil, keywords: [String]? = nil) {
            self.provider = provider
            self.userInputAudioFormat = userInputAudioFormat
            self.keywords = keywords
            self.quality = .high
        }

        private init(
            quality: ElevenLabs.ASRConversationalConfig.Quality,
            provider: ElevenLabs.ASRConversationalConfig.Provider?,
            userInputAudioFormat: ElevenLabs.ASRConversationalConfig.UserInputAudioFormat?,
            keywords: [String]?
        ) {
            self.quality = quality
            self.provider = provider
            self.userInputAudioFormat = userInputAudioFormat
            self.keywords = keywords
        }
    }
}

extension ElevenLabs.ASRConversationalConfig.Quality {
    public var description: String { rawValue }
}

extension ElevenLabs.ASRConversationalConfig.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elevenlabs": .elevenlabs
            case "scribe_realtime": .scribeRealtime
            case "scribe_v2_turbo": .scribeV2Turbo
            case "scribe_v3_live": .scribeV3Live
            case "scribe_v3_live_medical": .scribeV3LiveMedical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevenlabs: "elevenlabs"
        case .scribeRealtime: "scribe_realtime"
        case .scribeV2Turbo: "scribe_v2_turbo"
        case .scribeV3Live: "scribe_v3_live"
        case .scribeV3LiveMedical: "scribe_v3_live_medical"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ASRConversationalConfig.UserInputAudioFormat {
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

extension ElevenLabs.ASRConversationalConfig {
    public enum Quality: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case high
    }
}

extension ElevenLabs.ASRConversationalConfig {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenlabs
        case scribeRealtime
        case scribeV2Turbo
        case scribeV3Live
        case scribeV3LiveMedical
        case other(String)
    }
}

extension ElevenLabs.ASRConversationalConfig {
    public enum UserInputAudioFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
