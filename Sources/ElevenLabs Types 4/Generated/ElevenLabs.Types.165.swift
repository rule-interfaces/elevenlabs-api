public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicSentimentAggregate: Hashable, Sendable, JSON.Coded {
        public var sentiment: ElevenLabs.NumericDistributionAggregate?
        public var frustration: ElevenLabs.NumericDistributionAggregate?
        public var positiveCount: Int64?
        public var neutralCount: Int64?
        public var negativeCount: Int64?

        public init(
            sentiment: ElevenLabs.NumericDistributionAggregate? = nil,
            frustration: ElevenLabs.NumericDistributionAggregate? = nil,
            positiveCount: Int64? = nil,
            neutralCount: Int64? = nil,
            negativeCount: Int64? = nil
        ) {
            self.sentiment = sentiment
            self.frustration = frustration
            self.positiveCount = positiveCount
            self.neutralCount = neutralCount
            self.negativeCount = negativeCount
        }
    }
}
