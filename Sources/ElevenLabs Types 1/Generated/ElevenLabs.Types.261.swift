public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITurnDetection: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.OpenAITurnDetection.TypeValue?
        public var eagerness: ElevenLabs.OpenAITurnDetection.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var turnTimeout: Double?

        public init(
            type: ElevenLabs.OpenAITurnDetection.TypeValue? = nil,
            eagerness: ElevenLabs.OpenAITurnDetection.Eagerness? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            turnTimeout: Double? = nil
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.turnTimeout = turnTimeout
        }
    }
}

extension ElevenLabs.OpenAITurnDetection.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "semantic_vad": .semanticVad
            case "server_vad": .serverVad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .semanticVad: "semantic_vad"
        case .serverVad: "server_vad"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAITurnDetection.Eagerness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAITurnDetection {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case semanticVad
        case serverVad
        case other(String)
    }
}

extension ElevenLabs.OpenAITurnDetection {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
