public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRunResultBucket: Hashable, Sendable, JSON.Coded {
        public var testRunIds: [String]
        public var title: String
        public var reason: String
        public var status: ElevenLabs.TestRunResultBucket.Status

        public init(testRunIds: [String], title: String, reason: String, status: ElevenLabs.TestRunResultBucket.Status) {
            self.testRunIds = testRunIds
            self.title = title
            self.reason = reason
            self.status = status
        }
    }
}

extension ElevenLabs.TestRunResultBucket.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "passed": .passed
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .passed: "passed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TestRunResultBucket {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case passed
        case failed
        case cancelled
        case other(String)
    }
}
