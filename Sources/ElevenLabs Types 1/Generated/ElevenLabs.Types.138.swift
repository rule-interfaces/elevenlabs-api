import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.KnowledgeBaseToolConfig.SystemToolType.knowledgeBase)
        public let systemToolType: ElevenLabs.KnowledgeBaseToolConfig.SystemToolType
        public var enabledStrategies: [ElevenLabs.KnowledgeBaseToolConfig.EnabledStrategies]?

        public init(enabledStrategies: [ElevenLabs.KnowledgeBaseToolConfig.EnabledStrategies]? = nil) {
            self.enabledStrategies = enabledStrategies
            self.systemToolType = .knowledgeBase
        }

        private init(systemToolType: ElevenLabs.KnowledgeBaseToolConfig.SystemToolType, enabledStrategies: [ElevenLabs.KnowledgeBaseToolConfig.EnabledStrategies]?) {
            self.systemToolType = systemToolType
            self.enabledStrategies = enabledStrategies
        }
    }
}

extension ElevenLabs.KnowledgeBaseToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseToolConfig.EnabledStrategies {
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

extension ElevenLabs.KnowledgeBaseToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case knowledgeBase = "knowledge_base"
    }
}

extension ElevenLabs.KnowledgeBaseToolConfig {
    public enum EnabledStrategies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cat
        case keyword
        case semantic
        case ls
        case other(String)
    }
}
