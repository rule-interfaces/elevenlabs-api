public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseDependentAgentsResponseModel: Hashable, Sendable, JSON.Coded {
        public var agents: [ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel.Agents]
        public var hasMore: Bool
        public var branches: [ElevenLabs.DependentBranchInfo]?
        public var nextCursor: String?

        public init(agents: [ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel.Agents], hasMore: Bool, branches: [ElevenLabs.DependentBranchInfo]? = nil, nextCursor: String? = nil) {
            self.agents = agents
            self.hasMore = hasMore
            self.branches = branches
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel.Agents {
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

extension ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel {
    public enum Agents: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}
