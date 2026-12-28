public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryFeedbackCommonModel: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.ConversationHistoryFeedbackCommonModel.TypeValue?
        public var overallScore: ElevenLabs.ConversationHistoryFeedbackCommonModel.OverallScore?
        public var likes: Int64?
        public var dislikes: Int64?
        public var rating: Int64?
        public var comment: String?

        public init(
            type: ElevenLabs.ConversationHistoryFeedbackCommonModel.TypeValue? = nil,
            overallScore: ElevenLabs.ConversationHistoryFeedbackCommonModel.OverallScore? = nil,
            likes: Int64? = nil,
            dislikes: Int64? = nil,
            rating: Int64? = nil,
            comment: String? = nil
        ) {
            self.type = type
            self.overallScore = overallScore
            self.likes = likes
            self.dislikes = dislikes
            self.rating = rating
            self.comment = comment
        }
    }
}

extension ElevenLabs.ConversationHistoryFeedbackCommonModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "thumbs": .thumbs
            case "rating": .rating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .thumbs: "thumbs"
        case .rating: "rating"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryFeedbackCommonModel.OverallScore {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "like": .like
            case "dislike": .dislike
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .like: "like"
        case .dislike: "dislike"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryFeedbackCommonModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case thumbs
        case rating
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryFeedbackCommonModel {
    public enum OverallScore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case like
        case dislike
        case other(String)
    }
}
