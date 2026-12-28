public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SentimentAggregate: Hashable, Sendable, JSON.Coded {
        public var scoredConversationCount: Int64
        public var positiveCount: Int64
        public var neutralCount: Int64
        public var negativeCount: Int64
        public var recentScoredConversationCount: Int64
        public var recentPositiveCount: Int64
        public var recentNeutralCount: Int64
        public var recentNegativeCount: Int64
        public var averageSentimentScore: Double?
        public var averageFrustrationScore: Double?
        public var recentAverageSentimentScore: Double?
        public var recentAverageFrustrationScore: Double?

        public init(
            scoredConversationCount: Int64,
            positiveCount: Int64,
            neutralCount: Int64,
            negativeCount: Int64,
            recentScoredConversationCount: Int64,
            recentPositiveCount: Int64,
            recentNeutralCount: Int64,
            recentNegativeCount: Int64,
            averageSentimentScore: Double? = nil,
            averageFrustrationScore: Double? = nil,
            recentAverageSentimentScore: Double? = nil,
            recentAverageFrustrationScore: Double? = nil
        ) {
            self.scoredConversationCount = scoredConversationCount
            self.positiveCount = positiveCount
            self.neutralCount = neutralCount
            self.negativeCount = negativeCount
            self.recentScoredConversationCount = recentScoredConversationCount
            self.recentPositiveCount = recentPositiveCount
            self.recentNeutralCount = recentNeutralCount
            self.recentNegativeCount = recentNegativeCount
            self.averageSentimentScore = averageSentimentScore
            self.averageFrustrationScore = averageFrustrationScore
            self.recentAverageSentimentScore = recentAverageSentimentScore
            self.recentAverageFrustrationScore = recentAverageFrustrationScore
        }
    }
}
