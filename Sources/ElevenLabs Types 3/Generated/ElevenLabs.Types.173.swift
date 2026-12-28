public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGuardrailConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var prompt: String
        public var isEnabled: Bool?
        public var executionMode: ElevenLabs.CustomGuardrailConfig.ExecutionMode?
        public var model: ElevenLabs.CustomGuardrailConfig.Model?
        public var serviceTier: ElevenLabs.CustomGuardrailConfig.ServiceTier?
        public var historyMessageCount: Int64?
        public var historyIncludeToolCalls: Bool?
        public var triggerAction: ElevenLabs.CustomGuardrailConfig.TriggerAction?
        public var includeRationale: Bool?
        public var evaluateFullResponseOnly: Bool?

        public init(
            name: String,
            prompt: String,
            isEnabled: Bool? = nil,
            executionMode: ElevenLabs.CustomGuardrailConfig.ExecutionMode? = nil,
            model: ElevenLabs.CustomGuardrailConfig.Model? = nil,
            serviceTier: ElevenLabs.CustomGuardrailConfig.ServiceTier? = nil,
            historyMessageCount: Int64? = nil,
            historyIncludeToolCalls: Bool? = nil,
            triggerAction: ElevenLabs.CustomGuardrailConfig.TriggerAction? = nil,
            includeRationale: Bool? = nil,
            evaluateFullResponseOnly: Bool? = nil
        ) {
            self.name = name
            self.prompt = prompt
            self.isEnabled = isEnabled
            self.executionMode = executionMode
            self.model = model
            self.serviceTier = serviceTier
            self.historyMessageCount = historyMessageCount
            self.historyIncludeToolCalls = historyIncludeToolCalls
            self.triggerAction = triggerAction
            self.includeRationale = includeRationale
            self.evaluateFullResponseOnly = evaluateFullResponseOnly
        }
    }
}

extension ElevenLabs.CustomGuardrailConfig.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "streaming": .streaming
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .streaming: "streaming"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CustomGuardrailConfig.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gemini-2.5-flash-lite": .gemini25FlashLite
            case "gemini-2.5-flash": .gemini25Flash
            case "gemini-3.1-flash-lite": .gemini31FlashLite
            case "gemini-3.5-flash": .gemini35Flash
            case "claude-haiku-4-5": .claudeHaiku45
            case "claude-sonnet-4-6": .claudeSonnet46
            case "gpt-5.4-nano": .gpt54Nano
            case "gpt-5.4-mini": .gpt54Mini
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gemini25FlashLite: "gemini-2.5-flash-lite"
        case .gemini25Flash: "gemini-2.5-flash"
        case .gemini31FlashLite: "gemini-3.1-flash-lite"
        case .gemini35Flash: "gemini-3.5-flash"
        case .claudeHaiku45: "claude-haiku-4-5"
        case .claudeSonnet46: "claude-sonnet-4-6"
        case .gpt54Nano: "gpt-5.4-nano"
        case .gpt54Mini: "gpt-5.4-mini"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CustomGuardrailConfig.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "fast": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .fast: "fast"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CustomGuardrailConfig.TriggerAction {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("end_call") { return .endCallTriggerAction(try ElevenLabs.EndCallTriggerAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("retry") { return .retryTriggerAction(try ElevenLabs.RetryTriggerAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endCallTriggerAction(let value): try ElevenLabs.EndCallTriggerAction.coder.json(value)
                case .retryTriggerAction(let value): try ElevenLabs.RetryTriggerAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.CustomGuardrailConfig {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streaming
        case blocking
        case other(String)
    }
}

extension ElevenLabs.CustomGuardrailConfig {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gemini25FlashLite
        case gemini25Flash
        case gemini31FlashLite
        case gemini35Flash
        case claudeHaiku45
        case claudeSonnet46
        case gpt54Nano
        case gpt54Mini
        case other(String)
    }
}

extension ElevenLabs.CustomGuardrailConfig {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case fast
        case other(String)
    }
}

extension ElevenLabs.CustomGuardrailConfig {
    public enum TriggerAction: Hashable, Sendable, JSON.Coded {
        indirect case endCallTriggerAction(ElevenLabs.EndCallTriggerAction)
        indirect case retryTriggerAction(ElevenLabs.RetryTriggerAction)
        case other(JSON)
    }
}
