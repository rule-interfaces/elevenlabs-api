public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnConfig: Hashable, Sendable, JSON.Coded {
        public var turnTimeout: Double?
        public var initialWaitTime: Double?
        public var silenceEndCallTimeout: Double?
        public var mode: ElevenLabs.TurnConfig.Mode?
        public var turnEagerness: ElevenLabs.TurnConfig.TurnEagerness?
        public var spellingPatience: ElevenLabs.TurnConfig.SpellingPatience?
        public var speculativeTurn: Bool?
        public var retranscribeOnTurnTimeout: Bool?
        public var turnModel: ElevenLabs.TurnConfig.TurnModel?
        public var interruptionIgnoreTerms: [String]?
        public var interruptionIgnoreTermLanguages: [String]?
        public var mergeWithDefaultIgnoreTerms: Bool?
        public var transcribeOnDisabledInterruptions: Bool?
        public var softTimeoutConfig: ElevenLabs.SoftTimeoutConfig?
        public var noisyEnvironmentDetection: Bool?
        public var noisyEnvironmentMessage: String?

        public init(
            turnTimeout: Double? = nil,
            initialWaitTime: Double? = nil,
            silenceEndCallTimeout: Double? = nil,
            mode: ElevenLabs.TurnConfig.Mode? = nil,
            turnEagerness: ElevenLabs.TurnConfig.TurnEagerness? = nil,
            spellingPatience: ElevenLabs.TurnConfig.SpellingPatience? = nil,
            speculativeTurn: Bool? = nil,
            retranscribeOnTurnTimeout: Bool? = nil,
            turnModel: ElevenLabs.TurnConfig.TurnModel? = nil,
            interruptionIgnoreTerms: [String]? = nil,
            interruptionIgnoreTermLanguages: [String]? = nil,
            mergeWithDefaultIgnoreTerms: Bool? = nil,
            transcribeOnDisabledInterruptions: Bool? = nil,
            softTimeoutConfig: ElevenLabs.SoftTimeoutConfig? = nil,
            noisyEnvironmentDetection: Bool? = nil,
            noisyEnvironmentMessage: String? = nil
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
            self.softTimeoutConfig = softTimeoutConfig
            self.noisyEnvironmentDetection = noisyEnvironmentDetection
            self.noisyEnvironmentMessage = noisyEnvironmentMessage
        }
    }
}

extension ElevenLabs.TurnConfig.Mode {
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

extension ElevenLabs.TurnConfig.TurnEagerness {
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

extension ElevenLabs.TurnConfig.SpellingPatience {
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

extension ElevenLabs.TurnConfig.TurnModel {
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

extension ElevenLabs.TurnConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silence
        case turn
        case other(String)
    }
}

extension ElevenLabs.TurnConfig {
    public enum TurnEagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case patient
        case normal
        case eager
        case other(String)
    }
}

extension ElevenLabs.TurnConfig {
    public enum SpellingPatience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case off
        case other(String)
    }
}

extension ElevenLabs.TurnConfig {
    public enum TurnModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case turnV2
        case turnV3
        case other(String)
    }
}
