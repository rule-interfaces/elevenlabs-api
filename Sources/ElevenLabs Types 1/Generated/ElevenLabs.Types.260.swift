import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIMCPTool: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenAIMCPTool.TypeValue.mcp)
        public let type: ElevenLabs.OpenAIMCPTool.TypeValue
        public var serverLabel: String
        public var serverUrl: String
        public var authorization: String?
        public var allowedTools: [String]?
        public var requireApproval: ElevenLabs.OpenAIMCPTool.RequireApproval?

        public init(serverLabel: String, serverUrl: String, authorization: String? = nil, allowedTools: [String]? = nil, requireApproval: ElevenLabs.OpenAIMCPTool.RequireApproval? = nil) {
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.authorization = authorization
            self.allowedTools = allowedTools
            self.requireApproval = requireApproval
            self.type = .mcp
        }

        private init(
            type: ElevenLabs.OpenAIMCPTool.TypeValue,
            serverLabel: String,
            serverUrl: String,
            authorization: String?,
            allowedTools: [String]?,
            requireApproval: ElevenLabs.OpenAIMCPTool.RequireApproval?
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.authorization = authorization
            self.allowedTools = allowedTools
            self.requireApproval = requireApproval
        }
    }
}

extension ElevenLabs.OpenAIMCPTool.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenAIMCPTool.RequireApproval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAIMCPTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension ElevenLabs.OpenAIMCPTool {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case always
        case other(String)
    }
}
