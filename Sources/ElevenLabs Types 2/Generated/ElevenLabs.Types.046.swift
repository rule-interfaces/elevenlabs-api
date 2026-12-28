public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignFollowUpRequestsResponse: Hashable, Sendable, JSON.Coded {
        public var callbacks: ElevenLabs.FollowUpRequestCounts
        public var redirects: ElevenLabs.FollowUpRequestCounts

        public init(callbacks: ElevenLabs.FollowUpRequestCounts, redirects: ElevenLabs.FollowUpRequestCounts) {
            self.callbacks = callbacks
            self.redirects = redirects
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttentionPageResponse: Hashable, Sendable, JSON.Coded {
        public var attention: [ElevenLabs.AttentionView]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(attention: [ElevenLabs.AttentionView], hasMore: Bool, nextCursor: String? = nil) {
            self.attention = attention
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
