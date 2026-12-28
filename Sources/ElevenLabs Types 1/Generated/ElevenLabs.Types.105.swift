public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSearchMatchResponseModel: Hashable, Sendable, JSON.Coded {
        public var field: ElevenLabs.IssueSearchMatchResponseModel.Field
        public var snippet: String
        public var highlightStart: Int64
        public var highlightEnd: Int64
        public var turnIndex: Int64?

        public init(field: ElevenLabs.IssueSearchMatchResponseModel.Field, snippet: String, highlightStart: Int64, highlightEnd: Int64, turnIndex: Int64? = nil) {
            self.field = field
            self.snippet = snippet
            self.highlightStart = highlightStart
            self.highlightEnd = highlightEnd
            self.turnIndex = turnIndex
        }
    }
}

extension ElevenLabs.IssueSearchMatchResponseModel.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "title": .title
            case "description": .description
            case "comment": .comment
            case "turn_comment": .turnComment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .title: "title"
        case .description: "description"
        case .comment: "comment"
        case .turnComment: "turn_comment"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.IssueSearchMatchResponseModel {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case title
        case description
        case comment
        case turnComment
        case other(String)
    }
}
