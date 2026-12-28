public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentThresholdGuardrail: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?
        public var threshold: ElevenLabs.ContentThresholdGuardrail.Threshold?

        public init(isEnabled: Bool? = nil, threshold: ElevenLabs.ContentThresholdGuardrail.Threshold? = nil) {
            self.isEnabled = isEnabled
            self.threshold = threshold
        }
    }
}

extension ElevenLabs.ContentThresholdGuardrail.Threshold.Choice {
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

extension ElevenLabs.ContentThresholdGuardrail.Threshold {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("low"), .string("medium"), .string("high")].contains(json) {
                    return .choice(try ElevenLabs.ContentThresholdGuardrail.Threshold.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .choice(let value): try ElevenLabs.ContentThresholdGuardrail.Threshold.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ContentThresholdGuardrail.Threshold {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension ElevenLabs.ContentThresholdGuardrail {
    public enum Threshold: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case choice(ElevenLabs.ContentThresholdGuardrail.Threshold.Choice)
        case other(JSON)
    }
}
