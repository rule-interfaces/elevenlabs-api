public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnConfigWorkflowOverride: Hashable, Sendable, JSON.Coded {
        public var turnTimeout: Double?
        public var initialWaitTime: Double?
        public var silenceEndCallTimeout: Double?
        public var mode: ElevenLabs.TurnConfigWorkflowOverride.Mode?
        public var turnEagerness: ElevenLabs.TurnConfigWorkflowOverride.TurnEagerness?
        public var spellingPatience: ElevenLabs.TurnConfigWorkflowOverride.SpellingPatience?
        public var speculativeTurn: Bool?
        public var retranscribeOnTurnTimeout: Bool?
        public var turnModel: ElevenLabs.TurnConfigWorkflowOverride.TurnModel?
        public var interruptionIgnoreTerms: [String]?
        public var interruptionIgnoreTermLanguages: [String]?
        public var mergeWithDefaultIgnoreTerms: Bool?
        public var transcribeOnDisabledInterruptions: Bool?
        public var softTimeoutConfig: ElevenLabs.SoftTimeoutConfigWorkflowOverride?
        public var noisyEnvironmentMessage: String?

        public init(
            turnTimeout: Double? = nil,
            initialWaitTime: Double? = nil,
            silenceEndCallTimeout: Double? = nil,
            mode: ElevenLabs.TurnConfigWorkflowOverride.Mode? = nil,
            turnEagerness: ElevenLabs.TurnConfigWorkflowOverride.TurnEagerness? = nil,
            spellingPatience: ElevenLabs.TurnConfigWorkflowOverride.SpellingPatience? = nil,
            speculativeTurn: Bool? = nil,
            retranscribeOnTurnTimeout: Bool? = nil,
            turnModel: ElevenLabs.TurnConfigWorkflowOverride.TurnModel? = nil,
            interruptionIgnoreTerms: [String]? = nil,
            interruptionIgnoreTermLanguages: [String]? = nil,
            mergeWithDefaultIgnoreTerms: Bool? = nil,
            transcribeOnDisabledInterruptions: Bool? = nil,
            softTimeoutConfig: ElevenLabs.SoftTimeoutConfigWorkflowOverride? = nil,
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
            self.noisyEnvironmentMessage = noisyEnvironmentMessage
        }
    }
}

extension ElevenLabs.TurnConfigWorkflowOverride.Mode {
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

extension ElevenLabs.TurnConfigWorkflowOverride.TurnEagerness {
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

extension ElevenLabs.TurnConfigWorkflowOverride.SpellingPatience {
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

extension ElevenLabs.TurnConfigWorkflowOverride.TurnModel {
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

extension ElevenLabs.TurnConfigWorkflowOverride {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silence
        case turn
        case other(String)
    }
}

extension ElevenLabs.TurnConfigWorkflowOverride {
    public enum TurnEagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case patient
        case normal
        case eager
        case other(String)
    }
}

extension ElevenLabs.TurnConfigWorkflowOverride {
    public enum SpellingPatience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case off
        case other(String)
    }
}

extension ElevenLabs.TurnConfigWorkflowOverride {
    public enum TurnModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case turnV2
        case turnV3
        case other(String)
    }
}
