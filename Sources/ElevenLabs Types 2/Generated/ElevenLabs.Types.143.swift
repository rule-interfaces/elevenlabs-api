public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIStoredSecretDependencies: Hashable, Sendable, JSON.Coded {
        public var tools: [ElevenLabs.ConvAIStoredSecretDependencies.Tools]
        public var agents: [ElevenLabs.ConvAIStoredSecretDependencies.Agents]
        public var others: [String]
        public var toolsHasMore: Bool?
        public var agentsHasMore: Bool?
        public var phoneNumbers: [ElevenLabs.DependentPhoneNumberIdentifier]?
        public var phoneNumbersHasMore: Bool?
        public var mcpServers: [ElevenLabs.ConvAIStoredSecretDependencies.McpServers]?

        public init(
            tools: [ElevenLabs.ConvAIStoredSecretDependencies.Tools],
            agents: [ElevenLabs.ConvAIStoredSecretDependencies.Agents],
            others: [String],
            toolsHasMore: Bool? = nil,
            agentsHasMore: Bool? = nil,
            phoneNumbers: [ElevenLabs.DependentPhoneNumberIdentifier]? = nil,
            phoneNumbersHasMore: Bool? = nil,
            mcpServers: [ElevenLabs.ConvAIStoredSecretDependencies.McpServers]? = nil
        ) {
            self.tools = tools
            self.agents = agents
            self.others = others
            self.toolsHasMore = toolsHasMore
            self.agentsHasMore = agentsHasMore
            self.phoneNumbers = phoneNumbers
            self.phoneNumbersHasMore = phoneNumbersHasMore
            self.mcpServers = mcpServers
        }
    }
}

extension ElevenLabs.ConvAIStoredSecretDependencies.Tools {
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

extension ElevenLabs.ConvAIStoredSecretDependencies.Agents {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") { return .dependentAvailableAgentIdentifier(try ElevenLabs.DependentAvailableAgentIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownAgentIdentifier(try ElevenLabs.DependentUnknownAgentIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableAgentIdentifier(let value): try ElevenLabs.DependentAvailableAgentIdentifier.coder.json(value)
                case .dependentUnknownAgentIdentifier(let value): try ElevenLabs.DependentUnknownAgentIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConvAIStoredSecretDependencies.McpServers {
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

extension ElevenLabs.ConvAIStoredSecretDependencies {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableToolIdentifier(ElevenLabs.DependentAvailableToolIdentifier)
        indirect case dependentUnknownToolIdentifier(ElevenLabs.DependentUnknownToolIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.ConvAIStoredSecretDependencies {
    public enum Agents: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.ConvAIStoredSecretDependencies {
    public enum McpServers: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableMcpServerIdentifier(ElevenLabs.DependentAvailableMCPServerIdentifier)
        indirect case dependentUnknownMcpServerIdentifier(ElevenLabs.DependentUnknownMCPServerIdentifier)
        case other(JSON)
    }
}
