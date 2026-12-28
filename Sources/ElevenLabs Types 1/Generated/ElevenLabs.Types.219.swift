public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoRebaseAttempt: Hashable, Sendable, JSON.Coded {
        public var outcome: ElevenLabs.AutoRebaseAttempt.Outcome
        public var attemptedAt: Int64

        public init(outcome: ElevenLabs.AutoRebaseAttempt.Outcome, attemptedAt: Int64) {
            self.outcome = outcome
            self.attemptedAt = attemptedAt
        }
    }
}

extension ElevenLabs.AutoRebaseAttempt.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "conflict": .conflict
            case "no_common_ancestor": .noCommonAncestor
            case "rejected": .rejected
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .conflict: "conflict"
        case .noCommonAncestor: "no_common_ancestor"
        case .rejected: "rejected"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AutoRebaseAttempt {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case conflict
        case noCommonAncestor
        case rejected
        case error
        case other(String)
    }
}
