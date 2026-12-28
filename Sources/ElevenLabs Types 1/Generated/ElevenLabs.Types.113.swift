import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClosedOutcome: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ClosedOutcome.Status.closed)
        public let status: ElevenLabs.ClosedOutcome.Status
        public var reason: ElevenLabs.ClosedOutcome.Reason
        public var at: Int64
        public var byUserId: String?

        public init(reason: ElevenLabs.ClosedOutcome.Reason, at: Int64, byUserId: String? = nil) {
            self.reason = reason
            self.at = at
            self.byUserId = byUserId
            self.status = .closed
        }

        private init(status: ElevenLabs.ClosedOutcome.Status, reason: ElevenLabs.ClosedOutcome.Reason, at: Int64, byUserId: String?) {
            self.status = status
            self.reason = reason
            self.at = at
            self.byUserId = byUserId
        }
    }
}

extension ElevenLabs.ClosedOutcome.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.ClosedOutcome.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "withdrawn": .withdrawn
            case "rejected": .rejected
            case "branch_archived": .branchArchived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .withdrawn: "withdrawn"
        case .rejected: "rejected"
        case .branchArchived: "branch_archived"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ClosedOutcome {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case closed
    }
}

extension ElevenLabs.ClosedOutcome {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case withdrawn
        case rejected
        case branchArchived
        case other(String)
    }
}
