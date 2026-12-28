public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspacesResponse: Hashable, Sendable, JSON.Coded {
        public var workspaces: [ElevenLabs.ResellerWorkspaceSummary]
        public var total: Int64
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(workspaces: [ElevenLabs.ResellerWorkspaceSummary], total: Int64, nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.workspaces = workspaces
            self.total = total
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
