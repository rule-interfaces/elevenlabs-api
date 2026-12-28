public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseTurnConfig: Hashable, Sendable, JSON.Coded {
        public var turnTimeout: Double?
        public var initialWaitTime: Double?
        public var silenceEndCallTimeout: Double?
        public var mode: ElevenLabs.BaseTurnConfig.Mode?
        public var turnEagerness: ElevenLabs.BaseTurnConfig.TurnEagerness?
        public var spellingPatience: ElevenLabs.BaseTurnConfig.SpellingPatience?
        public var speculativeTurn: Bool?
        public var retranscribeOnTurnTimeout: Bool?
        public var turnModel: ElevenLabs.BaseTurnConfig.TurnModel?
        public var interruptionIgnoreTerms: [String]?
        public var interruptionIgnoreTermLanguages: [String]?
        public var mergeWithDefaultIgnoreTerms: Bool?
        public var transcribeOnDisabledInterruptions: Bool?

        public init(
            turnTimeout: Double? = nil,
            initialWaitTime: Double? = nil,
            silenceEndCallTimeout: Double? = nil,
            mode: ElevenLabs.BaseTurnConfig.Mode? = nil,
            turnEagerness: ElevenLabs.BaseTurnConfig.TurnEagerness? = nil,
            spellingPatience: ElevenLabs.BaseTurnConfig.SpellingPatience? = nil,
            speculativeTurn: Bool? = nil,
            retranscribeOnTurnTimeout: Bool? = nil,
            turnModel: ElevenLabs.BaseTurnConfig.TurnModel? = nil,
            interruptionIgnoreTerms: [String]? = nil,
            interruptionIgnoreTermLanguages: [String]? = nil,
            mergeWithDefaultIgnoreTerms: Bool? = nil,
            transcribeOnDisabledInterruptions: Bool? = nil
        ) {
            self.turnTimeout = turnTimeout
            self.initialWaitTime = initialWaitTime
            self.silenceEndCallTimeout = silenceEndCallTimeout
            self.mode = mode
            self.turnEagerness = turnEagerness
            self.spellingPatience = spellingPatience
            self.speculativeTurn = speculativeTurn
            self.retranscribeOnTurnTimeout = retranscribeOnTurnTimeout
            self.turnModel = turnModel
            self.interruptionIgnoreTerms = interruptionIgnoreTerms
            self.interruptionIgnoreTermLanguages = interruptionIgnoreTermLanguages
            self.mergeWithDefaultIgnoreTerms = mergeWithDefaultIgnoreTerms
            self.transcribeOnDisabledInterruptions = transcribeOnDisabledInterruptions
        }
    }
}

extension ElevenLabs.BaseTurnConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "silence": .silence
            case "turn": .turn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .silence: "silence"
        case .turn: "turn"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BaseTurnConfig.TurnEagerness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "patient": .patient
            case "normal": .normal
            case "eager": .eager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .patient: "patient"
        case .normal: "normal"
        case .eager: "eager"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BaseTurnConfig.SpellingPatience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BaseTurnConfig.TurnModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "turn_v2": .turnV2
            case "turn_v3": .turnV3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .turnV2: "turn_v2"
        case .turnV3: "turn_v3"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BaseTurnConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silence
        case turn
        case other(String)
    }
}

extension ElevenLabs.BaseTurnConfig {
    public enum TurnEagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case patient
        case normal
        case eager
        case other(String)
    }
}

extension ElevenLabs.BaseTurnConfig {
    public enum SpellingPatience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case off
        case other(String)
    }
}

extension ElevenLabs.BaseTurnConfig {
    public enum TurnModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case turnV2
        case turnV3
        case other(String)
    }
}
