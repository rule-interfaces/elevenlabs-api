public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionResellerWorkspacesBillingPeriodsResponse: Hashable, Sendable, JSON.Coded {
        public var workspaces: [ElevenLabs.ReceptionResellerWorkspaceBillingPeriods]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(workspaces: [ElevenLabs.ReceptionResellerWorkspaceBillingPeriods], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.workspaces = workspaces
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
