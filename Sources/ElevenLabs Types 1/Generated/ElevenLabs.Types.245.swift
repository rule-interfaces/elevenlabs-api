public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationCriteriaSummaryResult: Hashable, Sendable, JSON.Coded {
        public var result: ElevenLabs.EvaluationCriteriaSummaryResult.Result
        public var score: Int64?
        public var maxScore: Int64?

        public init(result: ElevenLabs.EvaluationCriteriaSummaryResult.Result, score: Int64? = nil, maxScore: Int64? = nil) {
            self.result = result
            self.score = score
            self.maxScore = maxScore
        }
    }
}

extension ElevenLabs.EvaluationCriteriaSummaryResult.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.EvaluationCriteriaSummaryResult {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}
