public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationChunkInput: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var durationMs: Int64
        public var positiveStyles: [String]
        public var negativeStyles: [String]?
        public var contextAdherence: ElevenLabs.GenerationChunkInput.ContextAdherence?
        public var conditioningRef: ElevenLabs.AudioRefChunk?
        public var conditionStrength: ElevenLabs.GenerationChunkInput.ConditionStrength?

        public init(
            text: String,
            durationMs: Int64,
            positiveStyles: [String],
            negativeStyles: [String]? = nil,
            contextAdherence: ElevenLabs.GenerationChunkInput.ContextAdherence? = nil,
            conditioningRef: ElevenLabs.AudioRefChunk? = nil,
            conditionStrength: ElevenLabs.GenerationChunkInput.ConditionStrength? = nil
        ) {
            self.text = text
            self.durationMs = durationMs
            self.positiveStyles = positiveStyles
            self.negativeStyles = negativeStyles
            self.contextAdherence = contextAdherence
            self.conditioningRef = conditioningRef
            self.conditionStrength = conditionStrength
        }
    }
}

extension ElevenLabs.GenerationChunkInput.ContextAdherence {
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

extension ElevenLabs.GenerationChunkInput.ConditionStrength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GenerationChunkInput {
    public enum ContextAdherence: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension ElevenLabs.GenerationChunkInput {
    public enum ConditionStrength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
