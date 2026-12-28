public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopedAnalysisResult: Hashable, Sendable, JSON.Coded {
        public var scope: ElevenLabs.ScopedAnalysisResult.Scope
        public var sourceAgentId: String
        public var successful: ElevenLabs.ScopedAnalysisResult.Successful
        public var sourceBranchId: String?
        public var evaluationCriteriaResults: [String: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]?
        public var dataCollectionResults: [String: ElevenLabs.DataCollectionResultCommonModel]?
        public var successScore: Double?

        public init(
            scope: ElevenLabs.ScopedAnalysisResult.Scope,
            sourceAgentId: String,
            successful: ElevenLabs.ScopedAnalysisResult.Successful,
            sourceBranchId: String? = nil,
            evaluationCriteriaResults: [String: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]? = nil,
            dataCollectionResults: [String: ElevenLabs.DataCollectionResultCommonModel]? = nil,
            successScore: Double? = nil
        ) {
            self.scope = scope
            self.sourceAgentId = sourceAgentId
            self.successful = successful
            self.sourceBranchId = sourceBranchId
            self.evaluationCriteriaResults = evaluationCriteriaResults
            self.dataCollectionResults = dataCollectionResults
            self.successScore = successScore
        }
    }
}

extension ElevenLabs.ScopedAnalysisResult.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ScopedAnalysisResult.Successful {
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

extension ElevenLabs.ScopedAnalysisResult {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}

extension ElevenLabs.ScopedAnalysisResult {
    public enum Successful: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}
