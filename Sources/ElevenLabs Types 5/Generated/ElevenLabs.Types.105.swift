public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryAnalysisCommonModel: Hashable, Sendable, JSON.Coded {
        public var callSuccessful: ElevenLabs.ConversationHistoryAnalysisCommonModel.CallSuccessful
        public var transcriptSummary: String
        public var evaluationCriteriaResults: [String: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]?
        public var dataCollectionResults: [String: ElevenLabs.DataCollectionResultCommonModel]?
        public var evaluationCriteriaResultsList: [ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]?
        public var dataCollectionResultsList: [ElevenLabs.DataCollectionResultCommonModel]?
        public var callSuccessScore: Double?
        public var callSummaryTitle: String?
        public var scoped: [ElevenLabs.ScopedAnalysisResult]?

        public init(
            callSuccessful: ElevenLabs.ConversationHistoryAnalysisCommonModel.CallSuccessful,
            transcriptSummary: String,
            evaluationCriteriaResults: [String: ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]? = nil,
            dataCollectionResults: [String: ElevenLabs.DataCollectionResultCommonModel]? = nil,
            evaluationCriteriaResultsList: [ElevenLabs.ConversationHistoryEvaluationCriteriaResultCommonModel]? = nil,
            dataCollectionResultsList: [ElevenLabs.DataCollectionResultCommonModel]? = nil,
            callSuccessScore: Double? = nil,
            callSummaryTitle: String? = nil,
            scoped: [ElevenLabs.ScopedAnalysisResult]? = nil
        ) {
            self.callSuccessful = callSuccessful
            self.transcriptSummary = transcriptSummary
            self.evaluationCriteriaResults = evaluationCriteriaResults
            self.dataCollectionResults = dataCollectionResults
            self.evaluationCriteriaResultsList = evaluationCriteriaResultsList
            self.dataCollectionResultsList = dataCollectionResultsList
            self.callSuccessScore = callSuccessScore
            self.callSummaryTitle = callSummaryTitle
            self.scoped = scoped
        }
    }
}

extension ElevenLabs.ConversationHistoryAnalysisCommonModel.CallSuccessful {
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

extension ElevenLabs.ConversationHistoryAnalysisCommonModel {
    public enum CallSuccessful: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}
