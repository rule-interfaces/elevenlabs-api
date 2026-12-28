public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConflictResolution: Hashable, Sendable, JSON.Coded {
        public var conflictId: String
        public var choice: ElevenLabs.ConflictResolution.Choice
        public var customValue: String?

        public init(conflictId: String, choice: ElevenLabs.ConflictResolution.Choice, customValue: String? = nil) {
            self.conflictId = conflictId
            self.choice = choice
            self.customValue = customValue
        }
    }
}

extension ElevenLabs.ConflictResolution.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "source": .source
            case "target": .target
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .source: "source"
        case .target: "target"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConflictResolution {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case source
        case target
        case custom
        case other(String)
    }
}
