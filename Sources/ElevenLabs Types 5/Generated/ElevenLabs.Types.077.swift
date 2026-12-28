public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspacesUsageResponse: Hashable, Sendable, JSON.Coded {
        public var startUnix: Int64
        public var endUnix: Int64
        public var workspaces: [ElevenLabs.ResellerWorkspaceUsage]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(startUnix: Int64, endUnix: Int64, workspaces: [ElevenLabs.ResellerWorkspaceUsage], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.startUnix = startUnix
            self.endUnix = endUnix
            self.workspaces = workspaces
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
