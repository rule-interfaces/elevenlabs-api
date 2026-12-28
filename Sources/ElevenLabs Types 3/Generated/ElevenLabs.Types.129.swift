public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryBatchCallModel: Hashable, Sendable, JSON.Coded {
        public var batchCallId: String
        public var batchCallRecipientId: String
        public var campaign: ElevenLabs.BatchCallingCampaignInformation?

        public init(batchCallId: String, batchCallRecipientId: String, campaign: ElevenLabs.BatchCallingCampaignInformation? = nil) {
            self.batchCallId = batchCallId
            self.batchCallRecipientId = batchCallRecipientId
            self.campaign = campaign
        }
    }
}
