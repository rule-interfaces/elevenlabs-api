public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthConnectionDependencies: Hashable, Sendable, JSON.Coded {
        public var tools: [ElevenLabs.AuthConnectionDependencies.Tools]?
        public var mcpServers: [ElevenLabs.AuthConnectionDependencies.McpServers]?
        public var integrationConnections: [ElevenLabs.DependentIntegrationConnectionIdentifier]?
        public var environmentVariables: [ElevenLabs.DependentEnvironmentVariableIdentifier]?

        public init(
            tools: [ElevenLabs.AuthConnectionDependencies.Tools]? = nil,
            mcpServers: [ElevenLabs.AuthConnectionDependencies.McpServers]? = nil,
            integrationConnections: [ElevenLabs.DependentIntegrationConnectionIdentifier]? = nil,
            environmentVariables: [ElevenLabs.DependentEnvironmentVariableIdentifier]? = nil
        ) {
            self.tools = tools
            self.mcpServers = mcpServers
            self.integrationConnections = integrationConnections
            self.environmentVariables = environmentVariables
        }
    }
}

extension ElevenLabs.AuthConnectionDependencies.Tools {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") { return .dependentAvailableToolIdentifier(try ElevenLabs.DependentAvailableToolIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownToolIdentifier(try ElevenLabs.DependentUnknownToolIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableToolIdentifier(let value): try ElevenLabs.DependentAvailableToolIdentifier.coder.json(value)
                case .dependentUnknownToolIdentifier(let value): try ElevenLabs.DependentUnknownToolIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AuthConnectionDependencies.McpServers {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") {
                    return .dependentAvailableMcpServerIdentifier(try ElevenLabs.DependentAvailableMCPServerIdentifier.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownMcpServerIdentifier(try ElevenLabs.DependentUnknownMCPServerIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableMcpServerIdentifier(let value): try ElevenLabs.DependentAvailableMCPServerIdentifier.coder.json(value)
                case .dependentUnknownMcpServerIdentifier(let value): try ElevenLabs.DependentUnknownMCPServerIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AuthConnectionDependencies {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableToolIdentifier(ElevenLabs.DependentAvailableToolIdentifier)
        indirect case dependentUnknownToolIdentifier(ElevenLabs.DependentUnknownToolIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.AuthConnectionDependencies {
    public enum McpServers: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableMcpServerIdentifier(ElevenLabs.DependentAvailableMCPServerIdentifier)
        indirect case dependentUnknownMcpServerIdentifier(ElevenLabs.DependentUnknownMCPServerIdentifier)
        case other(JSON)
    }
}
