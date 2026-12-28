public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FrustratedConversationRef: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var agentId: String
        public var startTimeUnixSecs: Int64
        public var overallLabel: ElevenLabs.FrustratedConversationRef.OverallLabel
        public var overallSentimentScore: Double
        public var overallFrustrationScore: Double

        public init(
            conversationId: String,
            agentId: String,
            startTimeUnixSecs: Int64,
            overallLabel: ElevenLabs.FrustratedConversationRef.OverallLabel,
            overallSentimentScore: Double,
            overallFrustrationScore: Double
        ) {
            self.conversationId = conversationId
            self.agentId = agentId
            self.startTimeUnixSecs = startTimeUnixSecs
            self.overallLabel = overallLabel
            self.overallSentimentScore = overallSentimentScore
            self.overallFrustrationScore = overallFrustrationScore
        }
    }
}

extension ElevenLabs.FrustratedConversationRef.OverallLabel {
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

extension ElevenLabs.FrustratedConversationRef {
    public enum OverallLabel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case neutral
        case negative
        case other(String)
    }
}
