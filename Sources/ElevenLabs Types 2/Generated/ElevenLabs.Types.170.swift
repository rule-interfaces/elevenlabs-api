public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionConversationAnalysis: Hashable, Sendable, JSON.Coded {
        public var isSpam: Bool
        public var title: String?
        public var summary: String?
        public var intent: String?
        public var priority: ElevenLabs.ReceptionConversationAnalysis.Priority?

        public init(isSpam: Bool, title: String? = nil, summary: String? = nil, intent: String? = nil, priority: ElevenLabs.ReceptionConversationAnalysis.Priority? = nil) {
            self.isSpam = isSpam
            self.title = title
            self.summary = summary
            self.intent = intent
            self.priority = priority
        }
    }
}

extension ElevenLabs.ReceptionConversationAnalysis.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "emergency": .emergency
            case "urgent": .urgent
            case "normal": .normal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emergency: "emergency"
        case .urgent: "urgent"
        case .normal: "normal"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionConversationAnalysis {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emergency
        case urgent
        case normal
        case other(String)
    }
}
