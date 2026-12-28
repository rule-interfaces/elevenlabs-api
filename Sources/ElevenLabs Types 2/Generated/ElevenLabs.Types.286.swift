public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicEvaluationCriteriaAggregate: Hashable, Sendable, JSON.Coded {
        public var criteriaId: String
        public var successCount: Int64?
        public var failureCount: Int64?
        public var unknownCount: Int64?

        public init(criteriaId: String, successCount: Int64? = nil, failureCount: Int64? = nil, unknownCount: Int64? = nil) {
            self.criteriaId = criteriaId
            self.successCount = successCount
            self.failureCount = failureCount
            self.unknownCount = unknownCount
        }
    }
}
