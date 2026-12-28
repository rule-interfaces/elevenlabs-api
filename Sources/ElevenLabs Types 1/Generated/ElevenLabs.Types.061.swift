public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PauseAllCampaignsResponse: Hashable, Sendable, JSON.Coded {
        public var pausedCampaignIds: [String]

        public init(pausedCampaignIds: [String]) {
            self.pausedCampaignIds = pausedCampaignIds
        }
    }
}
