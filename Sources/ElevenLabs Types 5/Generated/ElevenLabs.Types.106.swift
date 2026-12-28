import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTopicResponseModel: Hashable, Sendable, JSON.Coded {
        public var topicId: String
        public var label: String
        public var description: String
        public var conversationCount: Int64
        public var parentTopicId: String?
        @Named("x_2d")
        public var x2D: Double?
        @Named("y_2d")
        public var y2D: Double?
        public var metrics: ElevenLabs.TopicMetricsAggregate?
        public var successRate: Double?

        public init(
            topicId: String,
            label: String,
            description: String,
            conversationCount: Int64,
            parentTopicId: String? = nil,
            x2D: Double? = nil,
            y2D: Double? = nil,
            metrics: ElevenLabs.TopicMetricsAggregate? = nil,
            successRate: Double? = nil
        ) {
            self.topicId = topicId
            self.label = label
            self.description = description
            self.conversationCount = conversationCount
            self.parentTopicId = parentTopicId
            self.x2D = x2D
            self.y2D = y2D
            self.metrics = metrics
            self.successRate = successRate
        }
    }
}
