public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignLeadsResponse: Hashable, Sendable, JSON.Coded {
        public var leads: [ElevenLabs.LeadView]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(leads: [ElevenLabs.LeadView], hasMore: Bool, nextCursor: String? = nil) {
            self.leads = leads
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignCallsResponse: Hashable, Sendable, JSON.Coded {
        public var calls: [ElevenLabs.CallView]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(calls: [ElevenLabs.CallView], hasMore: Bool, nextCursor: String? = nil) {
            self.calls = calls
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
