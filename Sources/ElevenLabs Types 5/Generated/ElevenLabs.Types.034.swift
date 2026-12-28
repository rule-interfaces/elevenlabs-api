public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseAgentBranchSummary: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.AgentBranchSummary]
        public var meta: ElevenLabs.ListResponseMeta?

        public init(results: [ElevenLabs.AgentBranchSummary], meta: ElevenLabs.ListResponseMeta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedResultAgentMergeProposalResponse: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.AgentMergeProposalResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(results: [ElevenLabs.AgentMergeProposalResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.results = results
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
