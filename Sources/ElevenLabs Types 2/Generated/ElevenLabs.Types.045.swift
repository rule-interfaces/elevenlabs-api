public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressLeadResponse: Hashable, Sendable, JSON.Coded {
        public var campaignId: String
        public var leadId: String
        public var hasCallsInFlight: Bool

        public init(campaignId: String, leadId: String, hasCallsInFlight: Bool) {
            self.campaignId = campaignId
            self.leadId = leadId
            self.hasCallsInFlight = hasCallsInFlight
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignProgressResponse: Hashable, Sendable, JSON.Coded {
        public var leads: ElevenLabs.LeadsProgress
        public var conversations: ElevenLabs.ConversationProgress
        public var nextCallTimeUnix: Int64?

        public init(leads: ElevenLabs.LeadsProgress, conversations: ElevenLabs.ConversationProgress, nextCallTimeUnix: Int64? = nil) {
            self.leads = leads
            self.conversations = conversations
            self.nextCallTimeUnix = nextCallTimeUnix
        }
    }
}
