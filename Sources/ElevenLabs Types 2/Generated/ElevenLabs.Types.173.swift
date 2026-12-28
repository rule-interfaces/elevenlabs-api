public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationKnowledgeGap: Hashable, Sendable, JSON.Coded {
        public var knowledgeGapId: String
        public var question: String
        public var answer: String
        public var status: ElevenLabs.ReceptionConversationKnowledgeGap.Status
        public var createdAtUnix: Int64

        public init(knowledgeGapId: String, question: String, answer: String, status: ElevenLabs.ReceptionConversationKnowledgeGap.Status, createdAtUnix: Int64) {
            self.knowledgeGapId = knowledgeGapId
            self.question = question
            self.answer = answer
            self.status = status
            self.createdAtUnix = createdAtUnix
        }
    }
}

extension ElevenLabs.ReceptionConversationKnowledgeGap.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "answered": .answered
            case "dismissed": .dismissed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .answered: "answered"
        case .dismissed: "dismissed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationKnowledgeGap {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case answered
        case dismissed
        case other(String)
    }
}
