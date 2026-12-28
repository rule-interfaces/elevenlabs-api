public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitCampaignResponse: Hashable, Sendable, JSON.Coded {
        public var campaign: ElevenLabs.CampaignResponse
        public var created: Bool
        public var withinCallingWindow: Bool

        public init(campaign: ElevenLabs.CampaignResponse, created: Bool, withinCallingWindow: Bool) {
            self.campaign = campaign
            self.created = created
            self.withinCallingWindow = withinCallingWindow
        }
    }
}
