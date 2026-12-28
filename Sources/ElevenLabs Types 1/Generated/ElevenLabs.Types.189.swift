public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BehaviorOverride: Hashable, Sendable, JSON.Coded {
        public var verbosity: ElevenLabs.BehaviorOverride.Verbosity?
        public var outputFormat: ElevenLabs.BehaviorOverride.OutputFormat?
        public var interactionBudget: ElevenLabs.BehaviorOverride.InteractionBudget?

        public init(
            verbosity: ElevenLabs.BehaviorOverride.Verbosity? = nil,
            outputFormat: ElevenLabs.BehaviorOverride.OutputFormat? = nil,
            interactionBudget: ElevenLabs.BehaviorOverride.InteractionBudget? = nil
        ) {
            self.verbosity = verbosity
            self.outputFormat = outputFormat
            self.interactionBudget = interactionBudget
        }
    }
}

extension ElevenLabs.BehaviorOverride.Verbosity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "thorough": .thorough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .thorough: "thorough"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BehaviorOverride.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3_22050_32": .mp32205032
            case "mp3_44100_32": .mp34410032
            case "mp3_44100_64": .mp34410064
            case "mp3_44100_96": .mp34410096
            case "mp3_44100_128": .mp344100128
            case "mp3_44100_192": .mp344100192
            case "pcm_16000": .pcm16000
            case "pcm_22050": .pcm22050
            case "pcm_24000": .pcm24000
            case "pcm_44100": .pcm44100
            case "ulaw_8000": .ulaw8000
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp32205032: "mp3_22050_32"
        case .mp34410032: "mp3_44100_32"
        case .mp34410064: "mp3_44100_64"
        case .mp34410096: "mp3_44100_96"
        case .mp344100128: "mp3_44100_128"
        case .mp344100192: "mp3_44100_192"
        case .pcm16000: "pcm_16000"
        case .pcm22050: "pcm_22050"
        case .pcm24000: "pcm_24000"
        case .pcm44100: "pcm_44100"
        case .ulaw8000: "ulaw_8000"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BehaviorOverride.InteractionBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "realtime": .realtime
            case "5_minutes": ._5Minutes
            case "10_minutes": ._10Minutes
            case "1_hour": ._1Hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .realtime: "realtime"
        case ._5Minutes: "5_minutes"
        case ._10Minutes: "10_minutes"
        case ._1Hour: "1_hour"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BehaviorOverride {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case thorough
        case other(String)
    }
}

extension ElevenLabs.BehaviorOverride {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp32205032
        case mp34410032
        case mp34410064
        case mp34410096
        case mp344100128
        case mp344100192
        case pcm16000
        case pcm22050
        case pcm24000
        case pcm44100
        case ulaw8000
        case other(String)
    }
}

extension ElevenLabs.BehaviorOverride {
    public enum InteractionBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case realtime
        case _5Minutes
        case _10Minutes
        case _1Hour
        case other(String)
    }
}
