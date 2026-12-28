public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPTrunkOutboundCallResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var message: String
        public var conversationId: String?
        public var sipCallId: String?

        public init(success: Bool, message: String, conversationId: String? = nil, sipCallId: String? = nil) {
            self.success = success
            self.message = message
            self.conversationId = conversationId
            self.sipCallId = sipCallId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopAllCampaignsResponse: Hashable, Sendable, JSON.Coded {
        public var stoppedCampaignIds: [String]
        public var stoppingCampaignIds: [String]

        public init(stoppedCampaignIds: [String], stoppingCampaignIds: [String]) {
            self.stoppedCampaignIds = stoppedCampaignIds
            self.stoppingCampaignIds = stoppingCampaignIds
        }
    }
}
