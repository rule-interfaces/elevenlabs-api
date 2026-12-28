public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseToolInfo: Hashable, Sendable, JSON.Coded {
        public var enabledStrategies: [ElevenLabs.KnowledgeBaseToolInfo.EnabledStrategies]?

        public init(enabledStrategies: [ElevenLabs.KnowledgeBaseToolInfo.EnabledStrategies]? = nil) {
            self.enabledStrategies = enabledStrategies
        }
    }
}

extension ElevenLabs.KnowledgeBaseToolInfo.EnabledStrategies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cat": .cat
            case "keyword": .keyword
            case "semantic": .semantic
            case "ls": .ls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cat: "cat"
        case .keyword: "keyword"
        case .semantic: "semantic"
        case .ls: "ls"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KnowledgeBaseToolInfo {
    public enum EnabledStrategies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cat
        case keyword
        case semantic
        case ls
        case other(String)
    }
}
