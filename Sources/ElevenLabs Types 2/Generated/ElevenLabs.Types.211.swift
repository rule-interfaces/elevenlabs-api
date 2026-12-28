public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFeedback: Hashable, Sendable, JSON.Coded {
        public var score: ElevenLabs.UserFeedback.Score
        public var timeInCallSecs: Int64

        public init(score: ElevenLabs.UserFeedback.Score, timeInCallSecs: Int64) {
            self.score = score
            self.timeInCallSecs = timeInCallSecs
        }
    }
}

extension ElevenLabs.UserFeedback.Score {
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

extension ElevenLabs.UserFeedback {
    public enum Score: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case like
        case dislike
        case other(String)
    }
}
