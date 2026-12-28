public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamInviteResult: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var outcome: ElevenLabs.TeamInviteResult.Outcome
        public var errorStatus: String?

        public init(email: String, outcome: ElevenLabs.TeamInviteResult.Outcome, errorStatus: String? = nil) {
            self.email = email
            self.outcome = outcome
            self.errorStatus = errorStatus
        }
    }
}

extension ElevenLabs.TeamInviteResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invited": .invited
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invited: "invited"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TeamInviteResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invited
        case failed
        case other(String)
    }
}
