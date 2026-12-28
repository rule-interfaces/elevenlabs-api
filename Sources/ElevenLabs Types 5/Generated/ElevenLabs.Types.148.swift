public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicMetricsAggregate: Hashable, Sendable, JSON.Coded {
        public var conversationCount: Int64?
        public var sentiment: ElevenLabs.TopicSentimentAggregate?
        public var evaluationCriteria: [ElevenLabs.TopicEvaluationCriteriaAggregate]?

        public init(conversationCount: Int64? = nil, sentiment: ElevenLabs.TopicSentimentAggregate? = nil, evaluationCriteria: [ElevenLabs.TopicEvaluationCriteriaAggregate]? = nil) {
            self.conversationCount = conversationCount
            self.sentiment = sentiment
            self.evaluationCriteria = evaluationCriteria
        }
    }
}
