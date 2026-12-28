public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportUserMemoryResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var userId: String
        public var exportedAtUnixSecs: Int64
        public var entities: [ElevenLabs.RenderedUserMemoryEntity]

        public init(agentId: String, userId: String, exportedAtUnixSecs: Int64, entities: [ElevenLabs.RenderedUserMemoryEntity]) {
            self.agentId = agentId
            self.userId = userId
            self.exportedAtUnixSecs = exportedAtUnixSecs
            self.entities = entities
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentsPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var agents: [ElevenLabs.AgentSummaryResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(agents: [ElevenLabs.AgentSummaryResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.agents = agents
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
