public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSentimentAnalysis: Hashable, Sendable, JSON.Coded {
        public var overallLabel: ElevenLabs.ConversationSentimentAnalysis.OverallLabel
        public var overallSentimentScore: Double
        public var overallFrustrationScore: Double
        public var minUserSentimentScore: Double
        public var maxUserFrustrationScore: Double
        public var numScoredUserTurns: Int64

        public init(
            overallLabel: ElevenLabs.ConversationSentimentAnalysis.OverallLabel,
            overallSentimentScore: Double,
            overallFrustrationScore: Double,
            minUserSentimentScore: Double,
            maxUserFrustrationScore: Double,
            numScoredUserTurns: Int64
        ) {
            self.overallLabel = overallLabel
            self.overallSentimentScore = overallSentimentScore
            self.overallFrustrationScore = overallFrustrationScore
            self.minUserSentimentScore = minUserSentimentScore
            self.maxUserFrustrationScore = maxUserFrustrationScore
            self.numScoredUserTurns = numScoredUserTurns
        }
    }
}

extension ElevenLabs.ConversationSentimentAnalysis.OverallLabel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "positive": .positive
            case "neutral": .neutral
            case "negative": .negative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "positive"
        case .neutral: "neutral"
        case .negative: "negative"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationSentimentAnalysis {
    public enum OverallLabel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case neutral
        case negative
        case other(String)
    }
}
