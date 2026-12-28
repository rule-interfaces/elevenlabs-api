public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignPageResponse: Hashable, Sendable, JSON.Coded {
        public var campaigns: [ElevenLabs.CampaignResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(campaigns: [ElevenLabs.CampaignResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.campaigns = campaigns
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
