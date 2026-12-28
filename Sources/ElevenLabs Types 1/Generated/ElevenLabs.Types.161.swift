public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMetadataDBModel: Hashable, Sendable, JSON.Coded {
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var createdFrom: ElevenLabs.AgentMetadataDBModel.CreatedFrom?
        public var lastUpdatedFrom: ElevenLabs.AgentMetadataDBModel.LastUpdatedFrom?

        public init(
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            createdFrom: ElevenLabs.AgentMetadataDBModel.CreatedFrom? = nil,
            lastUpdatedFrom: ElevenLabs.AgentMetadataDBModel.LastUpdatedFrom? = nil
        ) {
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.createdFrom = createdFrom
            self.lastUpdatedFrom = lastUpdatedFrom
        }
    }
}

extension ElevenLabs.AgentMetadataDBModel.CreatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "ui": .ui
            case "api": .api
            case "template": .template
            case "architect": .architect
            case "mcp": .mcp
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .ui: "ui"
        case .api: "api"
        case .template: "template"
        case .architect: "architect"
        case .mcp: "mcp"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentMetadataDBModel.LastUpdatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "ui": .ui
            case "api": .api
            case "template": .template
            case "architect": .architect
            case "mcp": .mcp
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .ui: "ui"
        case .api: "api"
        case .template: "template"
        case .architect: "architect"
        case .mcp: "mcp"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentMetadataDBModel {
    public enum CreatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case ui
        case api
        case template
        case architect
        case mcp
        case unknown
        case other(String)
    }
}

extension ElevenLabs.AgentMetadataDBModel {
    public enum LastUpdatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case ui
        case api
        case template
        case architect
        case mcp
        case unknown
        case other(String)
    }
}
