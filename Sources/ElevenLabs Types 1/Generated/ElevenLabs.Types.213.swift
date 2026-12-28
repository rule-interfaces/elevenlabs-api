public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryEvaluationCriteriaResultCommonModel: Hashable, Sendable, JSON.Coded {
        public var criteriaId: String
        public var result: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.Result
        public var rationale: String
        public var name: String?
        public var scoringMode: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.ScoringMode?
        public var score: Int64?
        public var maxScore: Int64?

        public init(
            criteriaId: String,
            result: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.Result,
            rationale: String,
            name: String? = nil,
            scoringMode: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.ScoringMode? = nil,
            score: Int64? = nil,
            maxScore: Int64? = nil
        ) {
            self.criteriaId = criteriaId
            self.result = result
            self.rationale = rationale
            self.name = name
            self.scoringMode = scoringMode
            self.score = score
            self.maxScore = maxScore
        }
    }
}

extension ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.Result {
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

extension ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel.ScoringMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "binary": .binary
            case "numeric_uniform": .numericUniform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .binary: "binary"
        case .numericUniform: "numeric_uniform"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel {
    public enum ScoringMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case binary
        case numericUniform
        case other(String)
    }
}
