public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPServerResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var config: ElevenLabs.MCPServerConfigOutput
        public var metadata: ElevenLabs.MCPServerMetadataResponseModel
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var dependentAgents: [ElevenLabs.MCPServerResponseModel.DependentAgents]?

        public init(
            id: String,
            config: ElevenLabs.MCPServerConfigOutput,
            metadata: ElevenLabs.MCPServerMetadataResponseModel,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            dependentAgents: [ElevenLabs.MCPServerResponseModel.DependentAgents]? = nil
        ) {
            self.id = id
            self.config = config
            self.metadata = metadata
            self.accessInfo = accessInfo
            self.dependentAgents = dependentAgents
        }
    }
}

extension ElevenLabs.MCPServerResponseModel.DependentAgents {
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

extension ElevenLabs.MCPServerResponseModel {
    public enum DependentAgents: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}
