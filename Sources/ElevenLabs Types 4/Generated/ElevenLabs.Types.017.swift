public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentIssuesPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var issues: [ElevenLabs.AgentIssueResponseModel]
        public var agentConversationTickets: [ElevenLabs.AgentIssueResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(issues: [ElevenLabs.AgentIssueResponseModel], agentConversationTickets: [ElevenLabs.AgentIssueResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.issues = issues
            self.agentConversationTickets = agentConversationTickets
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
