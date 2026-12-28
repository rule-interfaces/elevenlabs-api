public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedVoice: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var voiceId: String
        public var description: String?
        public var language: String?
        public var modelFamily: ElevenLabs.SupportedVoice.ModelFamily?
        public var optimizeStreamingLatency: Int64?
        public var stability: Double?
        public var speed: Double?
        public var similarityBoost: Double?
        public var cloneStrength: Double?
        public var gainDb: Double?

        public init(
            label: String,
            voiceId: String,
            description: String? = nil,
            language: String? = nil,
            modelFamily: ElevenLabs.SupportedVoice.ModelFamily? = nil,
            optimizeStreamingLatency: Int64? = nil,
            stability: Double? = nil,
            speed: Double? = nil,
            similarityBoost: Double? = nil,
            cloneStrength: Double? = nil,
            gainDb: Double? = nil
        ) {
            self.label = label
            self.voiceId = voiceId
            self.description = description
            self.language = language
            self.modelFamily = modelFamily
            self.optimizeStreamingLatency = optimizeStreamingLatency
            self.stability = stability
            self.speed = speed
            self.similarityBoost = similarityBoost
            self.cloneStrength = cloneStrength
            self.gainDb = gainDb
        }
    }
}

extension ElevenLabs.SupportedVoice.ModelFamily {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "turbo": .turbo
            case "flash": .flash
            case "multilingual": .multilingual
            case "v3_conversational": .v3Conversational
            case "v4": .v4
            case "v4_turbo": .v4Turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .turbo: "turbo"
        case .flash: "flash"
        case .multilingual: "multilingual"
        case .v3Conversational: "v3_conversational"
        case .v4: "v4"
        case .v4Turbo: "v4_turbo"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SupportedVoice {
    public enum ModelFamily: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case turbo
        case flash
        case multilingual
        case v3Conversational
        case v4
        case v4Turbo
        case other(String)
    }
}
