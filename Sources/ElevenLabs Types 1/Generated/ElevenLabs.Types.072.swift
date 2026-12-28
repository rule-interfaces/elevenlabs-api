public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRule: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var priority: ElevenLabs.AgentRule.Priority?
        public var id: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(title: String, description: String, priority: ElevenLabs.AgentRule.Priority? = nil, id: String? = nil, createdAtUnix: Int64? = nil, updatedAtUnix: Int64? = nil) {
            self.title = title
            self.description = description
            self.priority = priority
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}

extension ElevenLabs.AgentRule.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "suggestion": .suggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .suggestion: "suggestion"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentRule {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case suggestion
        case other(String)
    }
}
