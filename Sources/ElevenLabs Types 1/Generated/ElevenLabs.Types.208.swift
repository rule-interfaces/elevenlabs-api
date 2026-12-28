public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseLocator: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.KnowledgeBaseLocator.TypeValue
        public var name: String
        public var id: String
        public var usageMode: ElevenLabs.KnowledgeBaseLocator.UsageMode?

        public init(type: ElevenLabs.KnowledgeBaseLocator.TypeValue, name: String, id: String, usageMode: ElevenLabs.KnowledgeBaseLocator.UsageMode? = nil) {
            self.type = type
            self.name = name
            self.id = id
            self.usageMode = usageMode
        }
    }
}

extension ElevenLabs.KnowledgeBaseLocator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "url": .url
            case "text": .text
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .url: "url"
        case .text: "text"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KnowledgeBaseLocator.UsageMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prompt": .prompt
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompt: "prompt"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KnowledgeBaseLocator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case url
        case text
        case folder
        case other(String)
    }
}

extension ElevenLabs.KnowledgeBaseLocator {
    public enum UsageMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}
